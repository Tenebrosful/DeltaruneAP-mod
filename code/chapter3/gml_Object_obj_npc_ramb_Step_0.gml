/// PATCH

/// REPLACE
        msgset(0, prize_text);
/// CODE
        t_itemid = 128;
        
        if (global.plot >= 160)
            t_itemid = 147;
        
        AP_sendLocation(t_itemid);
        msgsetsub(0, "(* You got ~1.)/%", AP_get_location_reward_text(t_itemid));
/// END