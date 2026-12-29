/// PATCH

/// BEFORE
if (scr_debug() && keyboard_check_pressed(ord("I")))
/// CODE
if (scr_debug() && keyboard_check_pressed(ord("T")))
{
    phaseturns = 4;
    myattackchoice = 5;
    difficulty = 0;
    
    if (!variable_global_exists("debug_turntimer"))
        global.debug_turntimer = 0;
}
/// END