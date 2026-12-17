/// PATCH

/// REPLACE
else
{
    instance_destroy();
}
/// CODE
else
{
    if (global.plot >= 40 && global.plot < 105)
    {
        blanket_marker = scr_marker(525, 108, spr_torhouse_chair_blanket);
        blanket_marker.depth = 100000;
        sparkle_marker = scr_marker(545, 135, spr_shine_white);
        sparkle_marker.depth = blanket_marker.depth - 10;
        
        with (sparkle_marker)
            image_speed = 0.1;
        
        sparkle_readable = instance_create(sparkle_marker.x - 10, sparkle_marker.y - 10, obj_readable_room1);
        
        with (sparkle_readable)
            extflag = "skip_intro";
        
        con = -1;
    }
    
    instance_destroy();
}
/// END