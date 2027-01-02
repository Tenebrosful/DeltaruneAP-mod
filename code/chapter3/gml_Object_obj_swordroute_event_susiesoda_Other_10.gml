/// PATCH

/// REPLACE
var itemgetstring = scr_itemget_anytype_text(itemid, "item");
msgsetloc(0, "* (You found a \\cYFlatSoda\\cW.)/", "obj_swordroute_event_susiesoda_slash_Other_10_gml_16_0");
msgnext(itemgetstring);
/// CODE
AP_sendLocation(184);
msgsetsub(0, "* (You found ~1.)/%", AP_get_location_reward_text(184));
/// END