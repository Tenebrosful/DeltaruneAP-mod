/// PATCH

/// REPLACE
iniwrite = ossafe_ini_open("dr.ini");
/// CODE
iniwrite = ossafe_ini_open(AP_get_save_folder_prefix() + "dr.ini");
/// END

/// REPLACE
if (!global.is_console)
{
#if CHAPTER_1
    file_copy("filech1_" + string(MENUCOORD[2]), "filech1_" + string(MENUCOORD[3]));
#else
    file_copy("filech" + CH + "_" + string(MENUCOORD[2]), "filech" + CH + "_" + string(MENUCOORD[3]));
#endif
    
    if (file_exists("keyconfig_" + string(MENUCOORD[2]) + ".ini"))
        file_copy("keyconfig_" + string(MENUCOORD[2]) + ".ini", "keyconfig_" + string(MENUCOORD[3]) + ".ini");
}
else
{
#if CHAPTER_1
    var file_to_copy = ds_map_find_value(global.savedata, "filech1_" + string(MENUCOORD[2]));
    var new_filename = "filech1_" + string(MENUCOORD[3]);
#else
    var file_to_copy = ds_map_find_value(global.savedata, "filech" + CH + "_" + string(MENUCOORD[2]));
    var new_filename = "filech" + CH + "_" + string(MENUCOORD[3]);
#endif
    var new_file = ossafe_file_text_open_write(new_filename);
    ds_map_set(new_file, "data", file_to_copy);
    ossafe_file_text_close(new_file);
    ossafe_savedata_save();
    
    if (ossafe_file_exists("keyconfig_" + string(MENUCOORD[2]) + ".ini"))
    {
        ossafe_ini_open("keyconfig_" + string(MENUCOORD[2]) + ".ini");
        var copy_border = ini_read_string("BORDER", "TYPE", global.screen_border_id);
        var copy_controls_list = [];
        var shoulder_reassign = obj_gamecontroller.gamepad_shoulderlb_reassign;
        
        for (var i = 0; i < 10; i += 1)
            copy_controls_list[i] = ini_read_real("GAMEPAD_CONTROLS", string(i), global.input_g[i]);
        
        shoulder_reassign = ini_read_real("SHOULDERLB_REASSIGN", "SHOULDERLB_REASSIGN", obj_gamecontroller.gamepad_shoulderlb_reassign);
        ossafe_ini_close();
        ossafe_ini_open("keyconfig_" + string(MENUCOORD[3]) + ".ini");
        ini_write_string("BORDER", "TYPE", copy_border);
        
        for (var i = 0; i < 10; i += 1)
            ini_write_real("GAMEPAD_CONTROLS", string(i), copy_controls_list[i]);
        
        ini_read_real("SHOULDERLB_REASSIGN", "SHOULDERLB_REASSIGN", shoulder_reassign);
        ossafe_ini_close();
    }
}
/// CODE
#if CHAPTER_1
var CH = string(global.chapter);
#endif
file_copy(AP_get_save_folder_prefix() + "filech" + CH + "_" + string(MENUCOORD[2]), AP_get_save_folder_prefix() + "filech" + CH + "_" + string(MENUCOORD[3]));
/// END
