/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
if (_place)
    exit;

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
    resume_music();
    
    with (obj_dogcheck2)
        queue_id -= 1;
    
    if (i_ex(obj_dw_bromide))
    {
        with (obj_dw_bromide)
            queue_id -= 1;
    }
    
#if CHAPTER_2
    if (i_ex(obj_marker))
    {
        with (obj_marker)
        {
            if (sprite_index == spr_dogcar)
                instance_destroy();
        }
    }
    
    instance_destroy(blackall);
#elsif CHAPTER_4
    with (_prophecy)
    {
        instance_destroy(prophecy_icon);
        instance_destroy(prophecy_text);
        instance_destroy();
    }
    
#endif
    instance_destroy();
}