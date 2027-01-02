/// PATCH

// Thanks NERS !
/// REPLACE
c_var_lerp_instance(blackall, "image_alpha", 0.75, 0, 10);
/// CODE
c_var_lerp_instance(blackall, "image_alpha", 0.75, 0, 11);
/// END

/// REPLACE
            swan_cover = scr_dark_marker(swanboat.x, swanboat.y, spr_swanboat_cover);
/// CODE
            if (global.fastswan)
                swan_cover = scr_dark_marker(swanboat.x, swanboat.y, spr_swanboat_cover_fast);
            else
                swan_cover = scr_dark_marker(swanboat.x, swanboat.y, spr_swanboat_cover);
/// END