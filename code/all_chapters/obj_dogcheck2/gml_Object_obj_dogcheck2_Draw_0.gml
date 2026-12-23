/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
#if CHAPTER_2
if (!trap)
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
else if (con < 0)
{
    exit;
}

if (maindog == -4)
{
    maindog = instance_create(camerax(), cameray() + (120 * trapdarkmultiplier), obj_marker);
    maindog.sprite_index = spr_dogcar;
    maindog.hspeed = 5 * trapdarkmultiplier;
    maindog.image_xscale = -1 * trapdarkmultiplier;
    maindog.image_yscale = 1 * trapdarkmultiplier;
    maindog.image_speed = 0.25;
    
    if (trap)
    {
        maindog.depth = -1000 - (y - cameray());
        maindog.persistent = true;
    }
    else
    {
        with (maindog)
            scr_depth();
    }
}

trigpoint = 11.375;

if ((trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)) || (trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)))
{
    var dognum = irandom_range(4, 8);
    
    for (var i = 0; i < dognum; i++)
    {
        var newdog = instance_create(camerax(), cameray() + ((120 + random_range(-40, 40)) * trapdarkmultiplier), obj_marker);
        newdog.sprite_index = spr_dogcar;
        newdog.hspeed = random_range(5, 8) * trapdarkmultiplier;
        newdog.image_xscale = -0.5 * trapdarkmultiplier;
        newdog.image_yscale = 0.5 * trapdarkmultiplier;
        newdog.friction = random_range(0.01, -0.01) * trapdarkmultiplier;
        newdog.image_speed = ((hspeed / 4) * 0.25) + 0.25;
        
        if (trap)
        {
            newdog.depth = -1000 - (y - cameray());
            newdog.persistent = true;
        }
        else
        {
            with (newdog)
                scr_depth();
        }
    }
}

trigpoint = 14;

if ((trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)) || (trackpos >= (trigpoint - 0.03) && trackpos <= (trigpoint + 0.01)))
{
    var dognum = irandom_range(5, 12);
    
    for (var i = 0; i < dognum; i++)
    {
        var newdog = instance_create(camerax() + (320 * trapdarkmultiplier), cameray() + ((120 + random_range(-40, 40)) * trapdarkmultiplier), obj_marker);
        newdog.sprite_index = spr_dogcar;
        newdog.hspeed = -random_range(5, 8) * trapdarkmultiplier;
        newdog.image_xscale = 0.5 * trapdarkmultiplier;
        newdog.image_yscale = 0.5 * trapdarkmultiplier;
        newdog.friction = random_range(0.01, -0.01) * trapdarkmultiplier;
        newdog.image_speed = ((hspeed / 4) * 0.25) + 0.25;
        
        if (trap)
        {
            newdog.depth = -1000 - (y - cameray());
            newdog.persistent = true;
        }
        else
        {
            with (newdog)
                scr_depth();
        }
    }
}

if (i_ex(obj_marker))
{
    with (obj_marker)
    {
        if (x > camerax() + (384 * other.trapdarkmultiplier))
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
        hspeed = -5 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax() + (320 * other.trapdarkmultiplier);
    }
    
    trigpoint = 5.643;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = 5 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax();
    }
    
    trigpoint = 8.653;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = -5 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax() + (320 * other.trapdarkmultiplier);
    }
    
    trigpoint = 11.375;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = 6 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax();
    }
    
    trigpoint = 14;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = -6 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax() + (320 * other.trapdarkmultiplier);
    }
    
    trigpoint = 16.557;
    
    if (other.trackpos >= (trigpoint - 0.03) && other.trackpos <= (trigpoint + 0.01))
    {
        hspeed = 4 * other.trapdarkmultiplier;
        image_xscale = -sign(hspeed) * other.trapdarkmultiplier;
        x = camerax();
    }
}
#else
if (!trap)
{
    if (scr_debug())
    {
        if (keyboard_check_pressed(ord("R")))
            room_restart();
    }
}
#if CHAPTER_3
else if (con >= 0)
{
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
    draw_sprite_ext(sprite_index, image_index, camerax() + (view_wport[0] / (4 / trapdarkmultiplier)), cameray() + (view_hport[0] / (4 / trapdarkmultiplier)), 4 * trapdarkmultiplier, 4 * trapdarkmultiplier, 0, c_white, 1);
}
#endif
#endif