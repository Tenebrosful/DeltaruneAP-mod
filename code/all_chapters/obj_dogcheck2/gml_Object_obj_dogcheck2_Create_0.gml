/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
_place = false;
trackpos = 0;
prev_trackpos = 0;
sndplay = 0;
con = -1;
queue_id = 0;

if (room == PLACE_DOGCHECK2)
    _place = true;

if (_place)
{
    snd_free_all();
#if CHAPTER_2
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("alarm_titlescreen.ogg", false);
#elsif CHAPTER_3
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("ch3_board3.ogg", false);
#elsif CHAPTER_4
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("annoying_prophecy.ogg", false);
#endif
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    mus_volume(SONG_THAT_EMERGES_FROM_A_DOG[1], 0, 0);
#if CHAPTER_2
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("alarm_titlescreen.ogg");
#elsif CHAPTER_3
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("ch3_board3.ogg");
#elsif CHAPTER_4
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("annoying_prophecy.ogg");
#endif
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
}
else
{
    persistent = true;
}

#if CHAPTER_2
timer = 0;
maindog = 0;
#elsif CHAPTER_3
if (_place)
{
    var _dog = scr_marker(camerax() + (view_wport[0] / 4), cameray() + (view_hport[0] / 4), spr_dog_board);
    
    with (_dog)
    {
        image_speed = 0.1;
        image_xscale = 4;
        image_yscale = 4;
    }
}
else
{
    sprite_index = spr_dog_board;
    image_speed = 0.1;
    depth = -100;
}
#elsif CHAPTER_4
if (_place)
{
    _prophecy = instance_create(camerax() + 160, cameray() + 120, obj_dw_church_prophecy);
    _prophecy.extflag = "uz";
    _prophecy.active = true;
}
#endif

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
    queue_id = instance_number(obj_dogcheck2) + instance_number(obj_dw_bromide);
};

play_dog = function()
{
    pause_music();
#if CHAPTER_2
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("alarm_titlescreen.ogg", false);
#elsif CHAPTER_3
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("ch3_board3.ogg", false);
#elsif CHAPTER_4
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("annoying_prophecy.ogg", false);
#endif
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    mus_volume(SONG_THAT_EMERGES_FROM_A_DOG[1], 0, 0);
#if CHAPTER_2
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("alarm_titlescreen.ogg");
#elsif CHAPTER_3
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("ch3_board3.ogg");
#elsif CHAPTER_4
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("annoying_prophecy.ogg");
#endif
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
    
    if ((global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30) && variable_global_exists("dogcheck_mus_pos"))
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], global.dogcheck_mus_pos);
    
#if CHAPTER_2
    prev_camerax = camerax();
    prev_cameray = cameray();
    blackall = scr_dark_marker(camerax() - 10, cameray() - 10, spr_pixel_white);
    
    with (blackall)
    {
        image_xscale = 700;
        image_yscale = 700;
        depth = -100;
        persistent = true;
        image_blend = c_black;
    }
#elsif CHAPTER_4
    prev_camerax = camerax();
    prev_cameray = cameray();
    _prophecy = instance_create(camerax() + 160, cameray() + 120, obj_dw_church_prophecy);
    
    with (_prophecy)
    {
        extflag = "uz";
        trap = true;
        active = true;
    }
#endif
    
    con = 0;
};
