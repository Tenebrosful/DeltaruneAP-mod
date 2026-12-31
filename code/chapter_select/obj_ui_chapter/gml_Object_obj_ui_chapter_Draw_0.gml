/// PATCH

/// REPLACE
if (_enabled)
{
    for (var i = 0; i < array_length(_completed_files); i++)
    {
        var star_index = _completed_files[i];
        draw_sprite_ext(spr_ui_star, star_index, x + 180, y + 26 + (i * 12), 1, 1, 0, c_white, _alpha);
    }
}
/// CODE
if (_enabled && global.AP_include_chapters[_chapter - 1])
{
    var did = variable_struct_get(global.AP_completed_chapters, _chapter);

    if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B && (_chapter == 2 || _chapter == 5))
    {
        did = variable_struct_get(global.AP_completed_chapters, string(_chapter) + "b");
    }
    
    var color = c_white;
    
    if (!did)
        color = c_dkgray;
    
    draw_sprite_ext(spr_archipelago_logo, 0, x + 180, y + 28, 1, 1, 0, color, 1);

    if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B && (_chapter == 2 || _chapter == 5))
    {
        draw_text_transformed(x + 206, y + 46, "B", 1, 1, 0);
    }
    
    if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.BOTH_ROUTES && (_chapter == 2 || _chapter == 5))
    {
        did = variable_struct_get(global.AP_completed_chapters, string(_chapter) + "b");
        color = c_white;
        
        if (!did)
            color = c_dkgray;
        
        draw_sprite_ext(spr_archipelago_logo, 0, x + 220, y + 28, 1, 1, 0, color, 1);
        draw_text_transformed(x + 246, y + 46, "B", 1, 1, 0);
    }
}
/// END

/// BEFORE
if (_title_enabled)

/// CODE
if (_chapter <= (array_length(global.AP_chapter_unlocked)))
{
    if (!global.AP_chapter_unlocked[_chapter - 1])
        _color = 8421504;
}
/// END