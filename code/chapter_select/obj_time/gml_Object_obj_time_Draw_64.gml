/// IMPORT
display_set_gui_maximise(2, 2);

if (quit_timer >= 1)
    draw_sprite_ext(spr_quitmessage, quit_timer / 7, 4, 4, 2, 2, 0, c_white, quit_timer / 15);

display_set_gui_size(640, 480);
