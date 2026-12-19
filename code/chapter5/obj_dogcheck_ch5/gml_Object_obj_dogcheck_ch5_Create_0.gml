/// IMPORT
_place = false;
trackpos = 0;
prev_trackpos = 0;
sndplay = 0;
con = -1;
queue_id = 0;

if (room == PLACE_DOGCHECK_CH5)
    _place = true;

if (_place)
{
    snd_free_all();
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("inukuma_wip.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    mus_volume(SONG_THAT_EMERGES_FROM_A_DOG[1], 0, 0);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("inukuma_wip.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
    _body_sprite = scr_marker(320, 318, spr_dogcheck_body);
    _head_sprite = scr_marker(_body_sprite.x - 7, _body_sprite.y + 70, spr_dogcheck_head);
    _head_sprite.depth = _body_sprite.depth - 10;
}
else
{
    persistent = true;
    visible = 1;
    depth = -100;
}

_head_siner = 0;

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
    queue_id = instance_number(obj_dogcheck_ch5) + instance_number(obj_dw_bromide);
};

play_dog = function()
{
    pause_music();
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("inukuma_wip.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    mus_volume(SONG_THAT_EMERGES_FROM_A_DOG[1], 0, 0);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("inukuma_wip.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
    
    if ((global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30) && variable_global_exists("dogcheck_mus_pos"))
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], global.dogcheck_mus_pos);
    
    con = 0;
};
