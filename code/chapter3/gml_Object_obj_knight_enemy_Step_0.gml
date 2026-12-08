/// PATCH

/// REPLACE
    if (global.mnfight == 2 && global.turntimer < 1 && global.hp[1] < 1 && global.hp[2] < 1 && global.hp[3] < 1 && endcon == 0)
/// CODE
    if (global.turntimer < 1 && global.hp[1] < 1 && global.hp[2] < 1 && global.hp[3] < 1 && endcon == 0)
/// END


/// REPLACE
        if (scr_get_knight_total_attempts() > 0)
        {
            scr_gameover();
        }
/// CODE
        if (scr_get_knight_total_attempts() > 0 || global.AP_secret_bosses_mandatory)
        {
            scr_gameover();
        }
/// END