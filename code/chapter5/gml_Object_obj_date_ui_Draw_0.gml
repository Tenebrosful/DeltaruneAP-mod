/// PATCH

/// AFTER
    if (i_ex(obj_pink_enemy))
        draw_text(camerax() + 10, cameray() + 41, "PHASE: " + string(obj_pink_enemy.datecount + 1));
/// CODE
    draw_text(camerax() + 10, cameray() + 54, "[PRESS T TO TOGGLE ENDLESS SINGING ATTACK]");
    
    if (!variable_global_exists("debug_turntimer"))
        global.debug_turntimer = false;
    
    draw_text(camerax() + 10, cameray() + 67, "ENDLESS SINGING ATTACK " + (global.debug_turntimer ? "ENABLED" : "DISABLED"));
/// END