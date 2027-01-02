/// IMPORT
if (!trap || con < 0)
    exit;

draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
draw_sprite_ext(spr_dogcheck_body, 0, camerax() + (320 / trapdarkmultiplier), cameray() + (318 / trapdarkmultiplier), 1 / trapdarkmultiplier, 1 / trapdarkmultiplier, 0, c_white, 1);
draw_sprite_ext(spr_dogcheck_head, 0, camerax() + (313 / trapdarkmultiplier), cameray() + (388 / trapdarkmultiplier), 1 / trapdarkmultiplier, 1 / trapdarkmultiplier, image_angle, c_white, 1);