/// PATCH

/// REPLACE
        msgset(0, prize_text);
/// CODE
        t_itemid = 128;
        
        if (global.plot >= 160)
            t_itemid = 147;
        
        msgset(0, string("(* You got {0}.)", AP_get_location_reward_text(t_itemid)));
        scr_msgfunc(function()
        {
            AP_sendLocation(t_itemid);
        });
/// END