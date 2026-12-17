/// PATCH .ignore if CHAPTER_1

/// BEFORE
    if (menu_go == 0 || menu_go == 1)
/// CODE
    menu_go = 2;
/// END

/// REPLACE
    if (menu_go == 2)
    {
        if (global.is_console)
            global.screen_border_alpha = 1;
        
        scr_windowcaption("DELTARUNE");
        global.tempflag[10] = 1;
        roomchoice = room_legend;
        global.plot = 0;
    }
/// CODE
    if (menu_go == 2)
    {
        global.screen_border_alpha = 1;
        scr_windowcaption("DELTARUNE");
        global.tempflag[10] = 1;
        roomchoice = room_legend;
        global.plot = 0;
    }
/// END

/// REPLACE
if (global.is_console)
{
    if (global.savedata_async_id >= 0)
        exit;
    
    if (!variable_global_exists("chapter"))
        exit;
    
    if (!textures_loaded)
        textures_loaded = loadtex.loaded;
    
#if CHAPTER_2
    if (textures_loaded)
    {
    }
    else
    {
        exit;
    }
#else
    if (textures_loaded)
        show_debug_message_concat("TEXTURES LOADED");
    else
        exit;
#endif
}
/// CODE
if (!variable_global_exists("chapter"))
    exit;

if (!textures_loaded)
    textures_loaded = loadtex.loaded;

if (textures_loaded)
    show_debug_message_concat("TEXTURES LOADED");
else
    exit;
/// END