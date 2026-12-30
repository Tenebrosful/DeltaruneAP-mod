/// IMPORT

if (global.savedata_async_id >= 0)
    exit;

if (!textures_loaded)
    textures_loaded = loadtex.loaded;

if (textures_loaded)
    show_debug_message_concat("TEXTURES LOADED");
else
    exit;

if (audio_group_is_loaded(audio_sfx))
{
    scr_windowcaption(scr_84_get_lang_string("obj_initializer2_slash_Step_0_gml_22_0"));
    global.tempflag[10] = 1;
    roomchoice = room_legend;
    global.plot = 0;
    room_goto(roomchoice);
}