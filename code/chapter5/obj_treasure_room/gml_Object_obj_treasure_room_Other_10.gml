/// PATCH

/// REPLACE
        var itemgetstring = scr_itemget_anytype_text(itemidchest, itemtype);
        msgsetsubloc(0, "* (You opened the treasure chest.^1)&* (Inside was \\cY~1\\cW.)/", itemname, "obj_treasure_room_slash_Other_10_gml_65_0");
        msgnext(itemgetstring);
/// CODE
        AP_sendLocation(t_itemid);
        msgsetsub(0, "* (Inside the treasure chest was ~1.)/%", AP_get_location_reward_text(t_itemid));
/// END