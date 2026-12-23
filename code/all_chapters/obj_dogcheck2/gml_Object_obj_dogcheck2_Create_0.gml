/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
if (!trap)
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

#if CHAPTER_2
timer = 0;
maindog = -4;
blackall = -4;
#elsif CHAPTER_3
if (trap)
{
    sprite_index = spr_dog_board;
    image_speed = 0.1;
}
else
{
    var _dog = scr_marker(camerax() + (view_wport[0] / 4), cameray() + (view_hport[0] / 4), spr_dog_board);
    
    with (_dog)
    {
        image_speed = 0.1;
        image_xscale = 4;
        image_yscale = 4;
    }
}

#elsif CHAPTER_4
_prophecy = -4;

if (!trap)
{
    _prophecy = instance_create(camerax() + 160, cameray() + 120, obj_dw_church_prophecy);
    _prophecy.extflag = "uz";
    _prophecy.active = true;
}

#endif
event_inherited();

#if CHAPTER_2
the_dog_is_driving_a_fisher_price_toy_car = function()
#elsif CHAPTER_3
the_dog_is_a_fantasy_version_of_itself_in_a_world_so_real_youll_forget_its_not = function()
#elsif CHAPTER_4
the_dog_is_just_as_the_ancient_prophecy_foretold_by_time_and_space_has_foretold_across_time_and_space = function()
#endif
{
    pause_music();
    visible = 1;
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
        depth = -1000;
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
