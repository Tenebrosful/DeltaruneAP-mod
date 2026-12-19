/// IMPORT
if (_place)
{
    buffer++;
    
    if (buffer < 60)
        exit;
    
    if (button1_p() && !start_timer)
    {
        fadeout = instance_create(0, 0, obj_fadeout);
        
        with (fadeout)
            fadespeed = 0.02;
        
        start_timer = true;
    }
    
    if (start_timer)
    {
        snd_free_all();
        restart_timer++;
    }
    
    if (restart_timer == 200)
        game_restart_true();
}
else
{
    if (con == -2)
    {
        if (queue_id == 1)
            play_dog();
    }
    
    if (con < 0)
        exit;
    
    if (con == 0)
    {
        trackpos = audio_sound_get_track_position(SONG_THAT_EMERGES_FROM_A_DOG[1]);
        
        if ((trackpos < prev_trackpos) || (trackpos > 30))
            con = 10;
        
        prev_trackpos = trackpos;
    }
    
    if (con == 10)
    {
        con = 11;
        snd_volume(SONG_THAT_EMERGES_FROM_A_DOG_2[1], 0, 30);
        var _scr = scr_script_delayed(scr_var, 30, "con", 12);
        _scr.persistent = true;
    }
    
    if (con == 12)
    {
        con = -1;
        
        if (global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30)
            global.dogcheck_mus_pos = audio_sound_get_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1]);
        
        snd_free(SONG_THAT_EMERGES_FROM_A_DOG[0]);
        snd_free(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
        window_set_caption(return_caption);
        resume_music();
        
        with (PROCESS_DOG)
            queue_id -= 1;
        
        if (i_ex(obj_dw_bromide))
        {
            with (obj_dw_bromide)
                queue_id -= 1;
        }
        
        instance_destroy();
    }
}