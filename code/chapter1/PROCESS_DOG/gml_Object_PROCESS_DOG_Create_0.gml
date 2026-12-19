/// IMPORT
_place = false;
visible = 1;
image_speed = 0.05;
buffer = 0;
start_timer = false;
restart_timer = 0;
trackpos = 0;
prev_trackpos = 0;
sndplay = 0;
return_caption = "";
con = -1;
queue_id = 0;

if (room == PLACE_DOG)
    _place = true;

if (_place)
{
    global.currentroom = scr_get_id_by_room_index(room);
    image_xscale = 2;
    image_yscale = 2;
    x = room_width / 2;
    y = room_height / 2;
    var pitch = 0.9 + random(0.1);
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("dogcheck.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG[0], 0, pitch);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("dogcheck.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG_2[0], 1, pitch);
    window_set_caption(scr_84_get_lang_string("PROCESS_DOG_slash_Create_0_gml_12_0"));
}
else
{
    depth = -100;
    persistent = true;
}

pause_music = function()
{
    if (snd_is_playing(global.currentsong[1]))
    {
        sndplay = 1;
        audio_pause_sound(global.currentsong[1]);
    }
    
    if (snd_is_playing(global.AP_music[1]))
    {
        sndplay = 2;
        audio_pause_sound(global.AP_music[1]);
    }
};

resume_music = function()
{
    if (sndplay >= 1)
        audio_resume_sound(global.currentsong[1]);
    
    if (sndplay == 2)
        audio_resume_sound(global.AP_music[1]);
};

queue = function()
{
    con = -2;
    queue_id = instance_number(PROCESS_DOG) + instance_number(obj_dw_bromide);
};

play_dog = function()
{
    pause_music();
    var pitch = 0.9 + random(0.1);
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("dogcheck.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG[0], 0, pitch);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("dogcheck.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG_2[0], 1, pitch);
    
    if ((global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30) && variable_global_exists("dogcheck_mus_pos"))
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], global.dogcheck_mus_pos);
    
    return_caption = window_get_caption();
    window_set_caption(scr_84_get_lang_string("PROCESS_DOG_slash_Create_0_gml_12_0"));
    con = 0;
};
