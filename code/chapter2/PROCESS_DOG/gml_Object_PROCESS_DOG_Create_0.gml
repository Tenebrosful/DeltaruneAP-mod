/// IMPORT
image_speed = 0.05;

if (!trap)
{
    visible = 1;
    image_xscale = 2;
    image_yscale = 2;
    x = room_width / 2;
    y = room_height / 2;
    SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG = snd_init("dogcheck.ogg");
    mus_loop_ext(SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG, 1, 0.9 + random(0.1));
    window_set_caption("DOGTARUNE");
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
    
    window_set_caption("DOGTARUNE");
    con = 0;
};
