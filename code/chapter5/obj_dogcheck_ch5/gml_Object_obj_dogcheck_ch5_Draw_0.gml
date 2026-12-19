/// IMPORT
if (_place)
    exit;

if (con < 0)
    exit;

_head_siner += 0.06;
draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)

if (global.darkzone == 0)
{
    draw_sprite_ext(spr_dogcheck_body, 0, camerax() + 160, cameray() + 159, 0.5, 0.5, 0, c_white, 1);
    draw_sprite_ext(spr_dogcheck_head, 0, camerax() + 156.5, cameray() + 194, 0.5, 0.5, sin(_head_siner) * 6, c_white, 1);
}
else
{
    draw_sprite_ext(spr_dogcheck_body, 0, camerax() + 320, cameray() + 318, 1, 1, 0, c_white, 1);
    draw_sprite_ext(spr_dogcheck_head, 0, camerax() + 313, cameray() + 388, 1, 1, sin(_head_siner) * 6, c_white, 1);
}