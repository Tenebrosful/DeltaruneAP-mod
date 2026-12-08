/// PATCH

/// REPLACE
        if (itemtype != "points")
/// CODE
        if (itemtype == "check")
        {
            global.flag[itemflag] = 1;
            msgnext(string("* (And found {0}!)/%", AP_get_location_reward_text(t_itemid)));
            scr_msgfunc(function()
            {
                var itemgetstring = scr_itemget_anytype_text(item_id, "check");
            });
        }
        else if (itemtype != "points")
/// END