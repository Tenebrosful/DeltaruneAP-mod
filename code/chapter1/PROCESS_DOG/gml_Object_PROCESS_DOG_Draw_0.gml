/// IMPORT
if (_place)
{
    draw_self();
}
else
{
    if (con < 0)
        exit;
    
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
    
    if (global.darkzone == 0)
        draw_sprite_ext(sprite_index, image_index, camerax() + 160, cameray() + 120, 2, 2, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, image_index, camerax() + 320, cameray() + 240, 4, 4, 0, c_white, 1);
}
