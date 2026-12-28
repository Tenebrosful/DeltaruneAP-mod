/// PATCH

/// PREPEND
draw_set_font(fnt_main);
/// END

/// REPLACE
    scr_draw_simple_menu(selection, _xalign, _yalign, 16, tracklist);
/// CODE
    var page_option_count = 10;
    var page_num = selection div page_option_count;
    var page_yoffset = (16 * page_option_count) * page_num;
    var max_index = array_length(tracklist) - 1;
    var max_page = max_index div page_option_count;
    var page_low_index = max(0, (page_num * page_option_count));
    var page_high_index = min(page_low_index + page_option_count - 1, max_index);
    
    for (var i = page_low_index; i <= page_high_index; i++)
    {
        draw_set_color(c_white);
        
        if (selection == i)
            draw_set_color(c_yellow);
        
        draw_text(_xalign, _yalign + (i * 16) - page_yoffset, tracklist[i]);
    }
/// END
