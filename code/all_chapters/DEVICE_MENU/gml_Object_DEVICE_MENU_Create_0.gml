/// PATCH

#if CHAPTER_1
/// REPLACE
TYPE = 0;

if (ossafe_file_exists("filech1_3"))
    TYPE = 1;

if (ossafe_file_exists("filech1_4"))
    TYPE = 1;

if (ossafe_file_exists("filech1_5"))
    TYPE = 1;
/// CODE
TYPE = 1
/// END

#elsif CHAPTER_2

/// REPLACE
TYPE = 1;
SUBTYPE = 0;
CH = string(global.chapter);

if (ossafe_file_exists("filech" + CH + "_3"))
    SUBTYPE = 1;

if (ossafe_file_exists("filech" + CH + "_4"))
    SUBTYPE = 1;

if (ossafe_file_exists("filech" + CH + "_5"))
    SUBTYPE = 1;
/// CODE
TYPE = 1;
SUBTYPE = 1;
CH = string(global.chapter);
/// END
#endif

#if !CHAPTER_1
/// REPLACE
if (ossafe_file_exists("dr.ini"))
{
    ossafe_ini_open("dr.ini");
/// CODE
if (ossafe_file_exists(AP_get_save_folder_prefix() + "dr.ini"))
{
    ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END

/// REPLACE
var INITMENU = 0;

if (ossafe_file_exists("dr.ini"))
{
    if (FILE[0] == 0 && FILE[1] == 0 && FILE[2] == 0)
    {
        if (COMPLETEFILE_PREV[0] == 1 || COMPLETEFILE_PREV[1] == 1 || COMPLETEFILE_PREV[2] == 1)
            INITMENU = 10;
        
        if (INCOMPLETE_LOAD == 1)
            INITMENU = 10;
    }
}

MENU_NO = INITMENU;
/// CODE
/// END

/// REPLACE
if (ossafe_file_exists("filech" + CH + "_0"))
/// CODE
if (ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + CH + "_0"))
/// END

/// REPLACE
if (ossafe_file_exists("filech" + CH + "_1"))
/// CODE
if (ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + CH + "_1"))
/// END

/// REPLACE
if (ossafe_file_exists("filech" + CH + "_2"))
/// CODE
if (ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + CH + "_2"))
/// END

/// AFTER
    INITLANG[i] = 0;
/// CODE
    ROUTE[i] = -1;
/// END
/// AFTER
            INITLANG[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "InitLang", 0);
/// CODE
            ROUTE[i] = ini_read_real(scr_ini_chapter(global.chapter, i), "Route", 0);
/// END
#endif

#if !CHAPTER_1
/// REPLACE
COMPLETEFILE_PREV[0] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_3");
COMPLETEFILE_PREV[1] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_4");
COMPLETEFILE_PREV[2] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_5");
INCOMPLETEFILE_PREV[0] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_0");
INCOMPLETEFILE_PREV[1] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_1");
INCOMPLETEFILE_PREV[2] = ossafe_file_exists("filech" + string(global.chapter - 1) + "_2");
/// CODE
COMPLETEFILE_PREV[0] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_3");
COMPLETEFILE_PREV[1] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_4");
COMPLETEFILE_PREV[2] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_5");
INCOMPLETEFILE_PREV[0] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_0");
INCOMPLETEFILE_PREV[1] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_1");
INCOMPLETEFILE_PREV[2] = ossafe_file_exists(AP_get_save_folder_prefix() + "filech" + string(global.chapter - 1) + "_2");

for (i = 0; i < 3; i++)
{
    COMPLETEFILE_PREV_NAME[i] = stringsetloc("NO DATA", "DEVICE_MENU_slash_Create_0_gml_182_0");
    COMPLETEFILE_PREV_TIME[i] = 0;
    COMPLETETIME_STRING[i] = "???";
    COMPLETEFILE_PREV_PLACE[i] = stringsetloc("CHAPTER 1", "DEVICE_MENU_slash_Create_0_gml_221_0");
    INCOMPLETEFILE_PREV_NAME[i] = stringsetloc("NO DATA", "DEVICE_MENU_slash_Create_0_gml_185_0");
    INCOMPLETEFILE_PREV_TIME[i] = 0;
}
/// END
#endif

#if CHAPTER_2
/// REPLACE
if (global.is_console)
    global.chapter_return = -1;
/// CODE
/// END
#endif