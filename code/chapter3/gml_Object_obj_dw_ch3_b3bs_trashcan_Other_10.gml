/// PATCH

/// REPLACE
        if (itemtype != "points")
/// CODE
        if (itemtype == "check")
        {
            global.flag[itemflag] = 1;
            msgnextsub("* (And found ~1!)/%", AP_get_location_reward_text(t_itemid));
            scr_msgfunc(function()
            {
                AP_sendLocation(t_itemid);
            });
        }
        else if (itemtype != "points")
/// END