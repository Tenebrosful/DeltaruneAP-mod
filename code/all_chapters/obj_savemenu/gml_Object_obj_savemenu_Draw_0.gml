/// PATCH .ignore if !CHAPTER_2

/// AFTER
    draw_text_width((160 * d) + xx, (85 * d) + yy, string_hash_to_newline(scr_roomname(room)), 360);
/// CODE
    if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
    {
        var current_color = draw_get_color();
        draw_set_color(c_red);
        draw_text((160 * d) + xx, (97 * d) + yy, "Side-B");
        draw_set_color(current_color);
    }
/// END

/// AFTER
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(camerax() + 320, cameray() + 32 + yoff, global.truename);
    draw_set_halign(fa_left);
    draw_text(camerax() + mx + 40, cameray() + 32 + yoff, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
/// CODE
    if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
    {
        var current_color = draw_get_color();
        draw_set_color(c_red);
        draw_text(camerax() + mx + 483 + 5, cameray() + 32 + yoff, "B");
        draw_set_color(current_color);
    }
/// END

/// AFTER
        if (mpos == i)
            draw_set_color(c_yellow);
        
        if (level_file[i] != 0)
        {
            draw_set_halign(fa_left);
            draw_text(camerax() + mx + 40 + 24, cameray() + my + 20 + (i * mspace), string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
/// CODE
            if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
            {
                var current_color = draw_get_color();
                draw_set_color(c_red);
                draw_text(camerax() + mx + 483 + 5, cameray() + my + 20 + (i * mspace), "B");
                draw_set_color(current_color);
            }
/// END

/// AFTER
        draw_text(camerax() + horzspace, ((15 + cameray() + 180) - 30) + currentSpace, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
/// CODE
        if (route_file[i] == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
        {
            var current_color = draw_get_color();
            draw_set_color(c_red);
            draw_text(((camerax() + 640) - horzspace) + 5, ((15 + cameray() + 180) - 30) + currentSpace, "B");
            draw_set_color(current_color);
        }
/// END

/// AFTER
        draw_text(camerax() + horzspace, (15 + cameray() + 180) - 30, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
/// CODE
        if (route_file[mpos] == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
        {
            var current_color = draw_get_color();
            draw_set_color(c_red);
            draw_text(((camerax() + 640) - horzspace) + 5, (15 + cameray() + 180) - 30, "B");
            draw_set_color(current_color);
        }
/// END