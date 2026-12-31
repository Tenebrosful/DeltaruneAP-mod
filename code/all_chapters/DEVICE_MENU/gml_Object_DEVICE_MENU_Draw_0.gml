/// PATCH

/// AFTER
        draw_set_alpha(0.4);
        draw_set_color(c_white);
/// CODE
#if CHAPTER_1 || CHAPTER_2
        draw_text_transformed(10, 230, "Archipelago " + get_version(), 0.5, 0.5, 0);
#else
        draw_text_transformed(9, 228, "Archipelago " + get_version(), 0.5, 0.5, 0);
#endif
/// END

#if CHAPTER_1
/// AFTER
    else
    {
        draw_set_color(COL_A);
/// CODE
        draw_text_transformed(10, 230, "Archipelago " + get_version(), 0.5, 0.5, 0);
/// END
#endif

#if CHAPTER_1
/// REPLACE
draw_text_shadow(__view_get(e__VW.XView, 0) + 8, __view_get(e__VW.YView, 0) + 4, "CHAPTER 1");
/// CODE
draw_text_shadow(__view_get(e__VW.XView, 0) + 8, __view_get(e__VW.YView, 0) + 4, "CHAPTER " + string(global.chapter) + " (Current Route: " + + AP_resolve_route_name(global.AP_current_route) + ")");
/// END
#else
/// REPLACE
draw_text_shadow(camerax() + 8, cameray() + 4, "CHAPTER " + string(global.chapter));
/// CODE
draw_text_shadow(camerax() + 8, cameray() + 4, "CHAPTER " + string(global.chapter) + " (Current Route: " + + AP_resolve_route_name(global.AP_current_route) + ")");
if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.BOTH_ROUTES && (global.chapter == 2 || global.chapter == 5))
{
    if (global.chapter == 2)
    {
        draw_text_shadow(camerax() + 8, cameray() + 16, "Side-B can begin after Noelle joining")
    }
    else
    {
        change_route = ""

        if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.ALL_RECRUITS)
        {
                change_route = AP_resolve_route_name(global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
        }
        else
        {
                change_route = AP_resolve_route_name(global.AP_ENUM_CHOSEN_ROUTE.ALL_RECRUITS)
        }

        draw_text_shadow(camerax() + 8, cameray() + 16, "Press K to start as " + change_route)
    }
}
/// END
#endif

#if !CHAPTER_1
/// REPLACE
        draw_text_shadow(40, 30, TEMPCOMMENT);
/// CODE
        if (MENU_NO == 10)
            draw_set_color(c_red);
        
        draw_text_shadow(40, 30, TEMPCOMMENT);
        
        if (MENU_NO == 10)
            draw_set_color(c_white);
/// END

/// AFTER
            draw_text_shadow(BOX_X1 + 180, BOX_Y1 + 5, NOWTIME);
            draw_set_halign(fa_left);
/// CODE
            var NOWROUTE = ROUTE[i];
            
            if (NOWROUTE == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
            {
                var current_color = draw_get_color();
                draw_set_color(c_red);
                draw_text_shadow(BOX_X1 + 185, BOX_Y1 + 5, "B");
                draw_set_color(current_color);
            }
/// END
#endif

#if CHAPTER_2
/// REPLACE
            if (MENU_NO == 10)
                TEMPCOMMENT = stringsetloc("Start Chapter 2 from Chapter 1's FILE.", "DEVICE_MENU_slash_Draw_0_gml_291_0");
/// CODE
            if (MENU_NO == 10)
                TEMPCOMMENT = stringsetsubloc("USING COMPLETION DATA ISN'T SUPPORTED.", string(global.chapter), string(global.chapter - 1), "DEVICE_MENU_slash_Draw_0_gml_387_0");
/// END
#endif

#if !CHAPTER_1 && !CHAPTER_2
/// REPLACE
            if (MENU_NO == 10)
                TEMPCOMMENT = stringsetsubloc("Start Chapter ~1 from Chapter ~2's FILE.", string(global.chapter), string(global.chapter - 1), "DEVICE_MENU_slash_Draw_0_gml_387_0");
/// CODE
            if (MENU_NO == 10)
                TEMPCOMMENT = stringsetsubloc("USING COMPLETION DATA ISN'T SUPPORTED.", string(global.chapter), string(global.chapter - 1), "DEVICE_MENU_slash_Draw_0_gml_387_0");
/// END
#endif