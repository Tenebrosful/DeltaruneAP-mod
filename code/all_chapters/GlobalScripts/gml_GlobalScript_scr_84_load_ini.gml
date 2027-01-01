/// PATCH

#if CHAPTER_1
/// REPLACE
    if (ossafe_file_exists("filech1_0"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(global.chapter, 0))
/// END

/// REPLACE
    if (ossafe_file_exists("filech1_1"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(global.chapter, 1))
/// END

/// REPLACE
    if (ossafe_file_exists("filech1_2"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(global.chapter, 2))
/// END

/// AFTER
                INITLANG[i] = ini_read_real("G" + string(i), "InitLang", 0);
/// CODE
                ROUTE[i] = ini_read_real("G" + string(i), "Route", 0);
/// END
#else
/// REPLACE
    if (ossafe_file_exists("filech" + CH + "_0"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(1, 0))
/// END

/// REPLACE
    if (ossafe_file_exists("filech" + CH + "_1"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(1, 1))
/// END

/// REPLACE
    if (ossafe_file_exists("filech" + CH + "_2"))
/// CODE
    if (scr_chapter_save_file_exists_in_slot(1, 2))
/// END

/// AFTER
                INITLANG[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "InitLang", 0);
/// CODE
                ROUTE[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "Route", 0);
/// END
#endif

/// REPLACE
    if (ossafe_file_exists("dr.ini"))
    {
        ossafe_ini_open("dr.ini");
/// CODE
    if (ossafe_file_exists(AP_get_save_folder_prefix() + "dr.ini"))
    {
        ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END

/// AFTER
        INITLANG[i] = 0;
/// CODE
        ROUTE[i] = -1;
/// END