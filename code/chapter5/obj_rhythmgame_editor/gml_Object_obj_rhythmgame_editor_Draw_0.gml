/// PATCH

/// PREPEND
draw_set_font(fnt_main);
/// END

/// REPLACE
    scr_draw_simple_menu(selection, _xalign, _yalign, 16, tracklist);
/// CODE
    for (var i = low_index; i <= high_index; i++)
    {
        draw_set_color(c_white);
        
        if (selection == i)
            draw_set_color(c_yellow);
        
        draw_text(_xalign, _yalign + ((i - low_index) * 16), tracklist[i]);
    }
/// END

/// REPLACE
    if (mousefade > 0)
        draw_sprite(spr_rhythmgame_editor_mouse, 0, mouse_x, mouse_y);
/// CODE
/// END