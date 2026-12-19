/// IMPORT
var propblue = 16764994;
var liteblue = 16777215;
image_blend = propblue;
var tilespr = 4066;
var tiletex = 1524;
width = 150;
height = 90;
var xsin = 0;
var ysin = (cos(siner / 12) * (global.darkzone ? 8 : 4));

if (active)
    image_alpha = lerp(image_alpha, 1.2, 0.1);
else
    image_alpha = lerp(image_alpha, 0, 0.2);

var onscreen = true;

if (image_alpha <= 0)
    onscreen = false;

var camx = camerax();
var camy = cameray();

if (x > (camx + 640 + (width * 2)) || x < (camx - (width * 2)) || y > (camy + 480 + (height * 2)) || y < (camy - (height * 2)))
    onscreen = false;

if (onscreen)
{
    if (angle == 90)
    {
        xsin = ysin;
        ysin = 0;
    }
    
    var textwidth = 320;
    
    if (!surface_exists(surf0))
        surf0 = surface_create(textwidth, height);
    
    if (!surface_exists(surf1))
        surf1 = surface_create(width, height);
    
    if (icon_sprite == -4)
    {
        if (prophecy_icon.custom_sprite != -4)
            icon_sprite = prophecy_icon.custom_sprite;
    }
    else
    {
        surface_set_target(surf0);
        draw_set_blend_mode(bm_normal);
        draw_sprite_tiled_ext(tilespr, 0, ceil(siner / 2), ceil(siner / 2), 1, 1, propblue, 1);
        draw_set_blend_mode(bm_subtract);
        draw_sprite_ext(icon_sprite, 0, width / 2, 28, 1, 1, 0, c_black, 1);
        draw_set_blend_mode(bm_normal);
        surface_reset_target();
    }
    
    var ogbg = 16775331;
    var linecol = merge_color(##8BE9EF, ##17EDFF, 0.5 + (sin(siner / 120) * 0.5));
    var gradalpha = 1;
    surface_set_target(surf1);
    draw_sprite_ext(spr_pxwhite, 0, 0, 0, width + 1, height + 1, 0, ogbg, gradalpha);
    draw_sprite_tiled_ext(tiletex, 0, ceil(-siner / 2), ceil(-siner / 2), 1, 1, linecol, gradalpha);
    var gradcol = 0;
    draw_sprite_ext(spr_gradient20, 0, 0, 0, width / 20, -3, 0, gradcol, gradalpha);
    draw_sprite_ext(spr_gradient20, 0, 0, height, width / 20, 3, 0, gradcol, gradalpha);
    draw_sprite_ext(spr_gradient20, 0, 0, 0, height / 20, 3, -90, gradcol, gradalpha);
    draw_sprite_ext(spr_gradient20, 0, width, height, height / 20, 3, 90, gradcol, gradalpha);
    draw_set_blend_mode(bm_subtract);
    draw_set_blend_mode(bm_normal);
    draw_set_blend_mode(bm_add);
    draw_surface(surf0, 0, 0);
    draw_surface(surf0, 0, 0);
    draw_surface(surf0, 0, 0);
    draw_set_blend_mode(bm_normal);
    surface_reset_target();
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + camerawidth() + 10, cameray() + cameraheight() + 10, c_black, c_black, c_black, c_black, false)
    
    for (var i = 1; i < 3; i++)
        draw_surface_ext(surf1, (x - width) + (ysin * (2 * i)) + (global.darkzone ? 10 : 0), (y - height) + (ysin * (2 * i)) + (global.darkzone ? 30 : 0), (global.darkzone ? 4 : 2), (global.darkzone ? 4 : 2), angle, c_white, image_alpha / 4);
    
    draw_surface_ext(surf1, (x - width) + xsin + (global.darkzone ? 10 : 0), (y - height) + ysin + (global.darkzone ? 30 : 0), (global.darkzone ? 4 : 2), (global.darkzone ? 4 : 2), angle, c_white, image_alpha);
}
