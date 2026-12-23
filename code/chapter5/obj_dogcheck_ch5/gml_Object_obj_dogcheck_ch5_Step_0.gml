/// IMPORT
if (!trap || con >= 0)
{
    _head_siner += 0.06;
    image_angle = sin(_head_siner) * 6;
}

if (trap)
{
    if (con == -2)
    {
        if (queue_id == 1)
            the_dog_is_a_danganronpa_reference_but_i_havent_played_it_so_i_cant_tell_you_any_of_the_specifics_about_it();
    }
    
    if (con < 0)
        exit;
    
    event_inherited();
}
else
{
    if (scr_debug())
    {
        if (sunkus_kb_check_pressed(ord("R")))
            room_restart();
    }
    
    _head_sprite.image_angle = image_angle;
}