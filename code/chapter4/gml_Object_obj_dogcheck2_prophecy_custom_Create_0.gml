/// IMPORT
init = false;
persistent = true;
custom_sprite = -4;
bg_surface = -4;
sprite_mask = -4;
sprite_x_offset = 0;
sprite_y_offset = 0;

initialize_sprite = function(arg0, arg1 = 0, arg2 = 0)
{
    sprite_mask = arg0;
    sprite_x_offset = arg1;
    sprite_y_offset = arg2;
    init = true;
};