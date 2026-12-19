/// IMPORT
if (!init)
    exit;

if (!sprite_exists(custom_sprite))
{
    if (!surface_exists(bg_surface))
        bg_surface = surface_create(320, 240);
    
    surface_set_target(bg_surface);
    draw_clear_alpha(c_black, 0);
    draw_set_color(c_white);
    ossafe_fill_rectangle(0, 0, 320, 240, false);
    gpu_set_blendenable(true);
    gpu_set_colorwriteenable(false, false, false, true);
    gpu_set_blendmode_ext(bm_inv_dest_alpha, bm_zero);
    gpu_set_alphatestenable(true);
    draw_set_alpha(1);
    draw_sprite(sprite_mask, 0, 99.5, 122);
    gpu_set_alphatestenable(false);
    gpu_set_blendmode(bm_normal);
    gpu_set_colorwriteenable(true, true, true, true);
    gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
    gpu_set_alphatestenable(true);
    gpu_set_alphatestenable(false);
    gpu_set_blendmode(bm_normal);
    surface_reset_target();
    custom_sprite = sprite_create_from_surface(bg_surface, 0, 0, 199, 124, false, false, 0, 0);
    sprite_set_offset(custom_sprite, sprite_get_width(custom_sprite) / 2, sprite_get_height(custom_sprite) / 2);
    surface_free(bg_surface);
}
else
{
}
