/// IMPORT
_head_siner = 0;

if (!trap)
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

event_inherited();

the_dog_is_a_danganronpa_reference_but_i_havent_played_it_so_i_cant_tell_you_any_of_the_specifics_about_it = function()
{
    pause_music();
    visible = 1;
    SONG_THAT_EMERGES_FROM_A_DOG[0] = snd_init("inukuma_wip.ogg", false);
    SONG_THAT_EMERGES_FROM_A_DOG[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG[0]);
    mus_volume(SONG_THAT_EMERGES_FROM_A_DOG[1], 0, 0);
    SONG_THAT_EMERGES_FROM_A_DOG_2[0] = snd_init("inukuma_wip.ogg");
    SONG_THAT_EMERGES_FROM_A_DOG_2[1] = mus_loop(SONG_THAT_EMERGES_FROM_A_DOG_2[0]);
    
    if ((global.AP_ost_shuffle || audio_sound_length(SONG_THAT_EMERGES_FROM_A_DOG[0]) > 30) && variable_global_exists("dogcheck_mus_pos"))
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], global.dogcheck_mus_pos);
    
    con = 0;
};
