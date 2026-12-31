/// PATCH

#if CHAPTER_1
/// REPLACE
    ossafe_ini_open("dr.ini");
/// CODE
    ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END

/// AFTER
    ini_write_real("G" + string(global.filechoice), "InitLang", global.flag[912]);
/// CODE
    ini_write_real("G" + string(global.filechoice), "Route", global.AP_current_route);
/// END
#else
/// REPLACE
    iniwrite = ossafe_ini_open("dr.ini");
/// CODE
    iniwrite = ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END
/// AFTER
    ini_write_real(scr_ini_chapter(global.chapter, global.filechoice), "InitLang", global.flag[912]);
/// CODE
    ini_write_real(scr_ini_chapter(global.chapter, global.filechoice), "Route", global.AP_current_route);
/// END
#endif