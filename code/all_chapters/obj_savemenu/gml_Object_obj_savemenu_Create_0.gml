/// PATCH

#if !CHAPTER_1 && !CHAPTER_2
/// REPLACE
if (ossafe_file_exists("dr.ini"))
{
    ini_ex = 1;
    iniread = ossafe_ini_open("dr.ini");
/// CODE
if (ossafe_file_exists(AP_get_save_folder_prefix() + "dr.ini"))
{
    ini_ex = 1;
    iniread = ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END
#endif

/// REPLACE
    if (ossafe_file_exists("dr.ini"))
    {
        ini_ex_file[i] = 1;
        iniread_file[i] = ossafe_ini_open("dr.ini");
/// CODE
    if (ossafe_file_exists(AP_get_save_folder_prefix() + "dr.ini"))
    {
        ini_ex_file[i] = 1;
        iniread_file[i] = ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END


#if !CHAPTER_1
/// AFTER
    roome_file[i] = 0;
/// CODE
    route_file[i] = -1;
/// END

/// AFTER
        time_file[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "Time", 0);
/// CODE
        route_file[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "Route", -1);
/// END
#endif