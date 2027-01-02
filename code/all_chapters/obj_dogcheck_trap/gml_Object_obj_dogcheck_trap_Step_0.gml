/// IMPORT
if (con == 0)
{
    trackpos = audio_sound_get_track_position(SONG_THAT_EMERGES_FROM_A_DOG[1]);
    
    if ((trackpos < prev_trackpos) || (trackpos > 17.50))
        con = 10;
    
    prev_trackpos = trackpos;
}

if (con == 10)
{
    con = 11;
    snd_volume(SONG_THAT_EMERGES_FROM_A_DOG_2[1], 0, 30);
    var _scr = scr_script_delayed(scr_var, 30, "con", 12);
    _scr.persistent = true;
    
    if (global.chapter >= 5)
        _scr.respect_plat_pause = false;
}

if (con == 12)
{
    con = -1;
    if (global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 17.50)
        variable_global_set(mus_pos_var, audio_sound_get_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1]));
    
    snd_free(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    snd_free(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
    resume_music();
    instance_destroy();
}