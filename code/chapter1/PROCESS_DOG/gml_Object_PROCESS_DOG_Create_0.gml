/// IMPORT
image_speed = 0.05;
buffer = 0;
start_timer = false;
restart_timer = 0;

if (!trap)
{
    global.currentroom = scr_get_id_by_room_index(room);
    visible = 1;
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

event_inherited();

the_dog_is_asleep = function()
{
    pause_music();
    visible = 1;
    var pitch = 0.9 + random(0.1);
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("dogcheck.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG[0], 0, pitch);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("dogcheck.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop_ext(SONG_THAT_EMERGES_FROM_A_DOG_2[0], 1, pitch);
    
    if ((global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30) && variable_global_exists("dogcheck_mus_pos"))
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], global.dogcheck_mus_pos);
    
    con = 0;
};
