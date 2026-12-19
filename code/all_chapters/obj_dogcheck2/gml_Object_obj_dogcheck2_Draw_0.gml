/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
#if CHAPTER_2
if (_place)
{
    trackpos = audio_sound_get_track_position(global.currentsong[1]);
    
    if (keyboard_check_pressed(ord("R")))
        room_restart();
    
    if (keyboard_check_pressed(ord("N")))
    {
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG[1], 10);
        audio_sound_set_track_position(SONG_THAT_EMERGES_FROM_A_DOG_2[1], 10);
    }
}
else
{
    if (con < 0)
        exit;
}

if (maindog == 0)
{
    if (_place)
        maindog = instance_create(0, 120, obj_marker);
    else
        maindog = instance_create(camerax(), cameray() + (global.darkzone ? 240 : 120), obj_marker);
    
    maindog.sprite_index = spr_dogcar;
    maindog.hspeed = (global.darkzone ? 10 : 5);
    maindog.image_xscale = (global.darkzone ? -2 : -1);
    maindog.image_yscale = (global.darkzone ? 2 : 1);
    maindog.image_speed = 0.25;
    
    if (!_place)
        maindog.persistent = true;
    
    with (maindog)
    {
        if (other._place)
            scr_depth();
        else
            depth = -120 - (y - cameray());
    }
}

trigpoint = 11.375;

if ((trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)) || (trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)))
{
    var dognum = irandom_range(4, 8);
    
    for (var i = 0; i < dognum; i++)
    {
        if (_place)
            var newdog = instance_create(0, 120 + random_range(-40, 40), obj_marker);
        else
            var newdog = instance_create(camerax(), (global.darkzone ? (cameray() + 240 + random_range(-80, 80)) : (cameray() + 120 + random_range(-40, 40))), obj_marker);
        
        newdog.sprite_index = spr_dogcar;
        newdog.hspeed = (global.darkzone ? random_range(10, 16) : random_range(5, 8));
        newdog.image_xscale = (global.darkzone ? -1 : -0.5);
        newdog.image_yscale = (global.darkzone ? 1 : 0.5);
        newdog.friction = random_range(0.01, -0.01);
        newdog.image_speed = ((hspeed / 4) * 0.25) + 0.25;
        
        if (!_place)
            newdog.persistent = true;
        
        with (newdog)
        {
            if (other._place)
                scr_depth();
            else
                depth = -120 - (y - cameray());
        }
    }
}

trigpoint = 14;

if ((trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)) || (trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)))
{
    var dognum = irandom_range(5, 12);
    
    for (var i = 0; i < dognum; i++)
    {
        if (_place)
            var newdog = instance_create(320, 120 + random_range(-40, 40), obj_marker);
        else
            var newdog = instance_create((global.darkzone ? (camerax() + 640) : (camerax() + 320)), (global.darkzone ? (cameray() + 240 + random_range(-80, 80)) : (cameray() + 120 + random_range(-40, 40))), obj_marker);
        
        newdog.sprite_index = spr_dogcar;
        newdog.hspeed = (global.darkzone ? -random_range(10, 16) : -random_range(5, 8));
        newdog.image_xscale = (global.darkzone ? 1 : 0.5);
        newdog.image_yscale = (global.darkzone ? 1 : 0.5);
        newdog.friction = random_range(0.01, -0.01);
        newdog.image_speed = ((hspeed / 4) * 0.25) + 0.25;
        
        if (!_place)
            newdog.persistent = true;
        
        with (newdog)
        {
            if (other._place)
                scr_depth();
            else
                depth = -120 - (y - cameray());
        }
    }
}

if (i_ex(obj_marker))
{
    with (obj_marker)
    {
        if ((other._place && (x > 384)) || (!other._place && (global.darkzone ? (x > camerax() + 768) : (x > camerax() + 384))))
        {
            if (id != other.maindog)
                instance_destroy();
        }
    }
}

with (maindog)
{
    trigpoint = 2.74;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? -10 : -5);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 320;
        else
            x = (global.darkzone ? (camerax() + 640) : (camerax() + 320));
    }
    
    trigpoint = 5.643;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? 10 : 5);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 0;
        else
            x = camerax();
    }
    
    trigpoint = 8.653;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? -10 : -5);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 320;
        else
            x = (global.darkzone ? (camerax() + 640) : (camerax() + 320));
    }
    
    trigpoint = 11.375;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? 12 : 6);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 0;
        else
            x = camerax();
    }
    
    trigpoint = 14;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? -12 : -6);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 320;
        else
            x = (global.darkzone ? (camerax() + 640) : (camerax() + 320));
    }
    
    trigpoint = 16.557;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = (global.darkzone ? 8 : 4);
        image_xscale = -sign(hspeed);
        
        if (global.darkzone == 1)
            image_xscale *= 2;
        
        if (other._place)
            x = 0;
        else
            x = camerax();
    }
}
#else
if (_place)
{
    if (scr_debug())
    {
        if (keyboard_check_pressed(ord("R")))
            room_restart();
    }
}
#if CHAPTER_3
else
{
    if (con < 0)
        exit;
    
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
    
    if (global.darkzone == 0)
        draw_sprite_ext(sprite_index, image_index, camerax() + (view_wport[0] / 4), cameray() + (view_hport[0] / 4), 4, 4, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, image_index, camerax() + (view_wport[0] / 2), cameray() + (view_hport[0] / 2), 8, 8, 0, c_white, 1);
}
#endif
#endif