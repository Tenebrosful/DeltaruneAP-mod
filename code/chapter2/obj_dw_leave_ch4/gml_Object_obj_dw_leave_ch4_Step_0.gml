/// IMPORT
if (con == 8)
{
    con = 9;
    scr_speaker("noelle");
    msgset(0, "\\EB* H-huh...^1?&* You want me to stay here?/");
    msgnextloc("\\EH* I... I guess I'll wait here then.../%");
    d_make();
}

if (con == 9 && !d_ex())
{
    kris_only = 1;
    global.customflags[global.custom_flags_indexes.gimme_noelle] = 1;
    con = 10;
}

if (con == 10)
{
    mus_volume(global.currentsong[1], 0, 30);
    mus_volume(global.AP_music[1], 0, 30);
    
    if (instance_exists(obj_mainchara))
    {
        obj_mainchara.visible = 0;
        kr_actor = instance_create_depth(obj_mainchara.x, obj_mainchara.y, obj_mainchara.depth, obj_actor);
        kr_actor.sprite_index = obj_mainchara.sprite_index;
        kr_actor.__x = kris_x + 6;
        kr_actor.__y = kris_y + 20;
        kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_actor.__x, kr_actor.__y, 4);
        var walktime = kr_walktime;
        
        with (kr_actor)
        {
            scr_set_facing_sprites("kris");
            fun = 1;
            image_speed = 0.25;
            scr_move_to_point_over_time(__x, __y, walktime);
        }
    }
    
    if (instance_exists(obj_caterpillarchara) && scr_havechar(2))
    {
        su_actor = instance_create_depth(global.cinstance[0].x, global.cinstance[0].y, global.cinstance[0].depth, obj_actor);
        su_actor.__x = sus_x;
        su_actor.__y = sus_y + 8;
        su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_actor.__x, su_actor.__y, 4) / 2;
        var walktime = su_walktime;
        kr_walktime = walktime;
        
        with (su_actor)
        {
            sprite_index = global.cinstance[0].sprite_index;
            scr_set_facing_sprites("susie");
            scr_move_to_point_over_time(__x, __y, walktime);
        }
        
        with (global.cinstance[0])
            visible = 0;
    }
    
    with (obj_caterpillarchara)
    {
        if (visible == 1)
        {
            me = scr_dark_marker_depth(x, y, 510000, sprite_index);
            visible = 0;
        }
    }
    
    contimer = 0;
    con = 11;
}

if (con == 11)
{
    contimer++;
    
    if (contimer >= (kr_walktime + 4))
    {
        con = 1;
        
        with (obj_actor)
        {
                visible = 0;
        }
        
        with (obj_dw_leave_ch4)
        {
            if (bottom == 1)
                draw_kris = 1;
        }
        
        with (obj_dw_leave_ch4)
        {
            if (bottom == 1)
                con = 15;
            else
                con = 1;
        }
    }
}
