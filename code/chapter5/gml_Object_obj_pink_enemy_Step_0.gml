/// PATCH

/// BEFORE
if (scr_debug() && keyboard_check_pressed(ord("I")))
/// CODE
if (!variable_global_exists("debug_turntimer"))
    global.debug_turntimer = false;

if (scr_debug() && keyboard_check_pressed(ord("T")))
{
    if (!global.debug_turntimer)
    {
        global.debug_turntimer = true;
        
        if (global.turntimer > 0 && instance_exists(obj_pink_curtains))
        {
            global.turntimer = 9999999;
            
            with (obj_pink_curtains)
                ammo = 0;
        }
    }
    else
    {
        global.debug_turntimer = false;
        
        if (global.turntimer > 0 && instance_exists(obj_pink_curtains))
            global.turntimer = 0;
    }
}

if (scr_debug() && global.debug_turntimer)
{
    if (phaseturns != 4 || myattackchoice != 5 || difficulty != 0)
    {
        phaseturns = 4;
        myattackchoice = 5;
        difficulty = 0;
    }
}
/// END