/// IMPORT
if (!trap)
{
    draw_self();
}
else if (con >= 0)
{
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
    draw_sprite_ext(sprite_index, image_index, camerax() + (160 * trapdarkmultiplier), cameray() + (120 * trapdarkmultiplier), 2 * trapdarkmultiplier, 2 * trapdarkmultiplier, 0, c_white, 1);
}
