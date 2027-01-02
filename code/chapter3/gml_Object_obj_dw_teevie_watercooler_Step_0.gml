/// PATCH

/// REPLACE
    msgnextloc("* (But^1, there was also \\cY500 POINTs\\cW)/%", "obj_dw_teevie_watercooler_slash_Step_0_gml_290_0");
/// CODE
    msgnextsub("* (But^1, also ~1/%", AP_get_location_reward_text(153));
/// END

/// REPLACE
    msgset(0, youopened);
    msgnextloc("* (inside was \\cY500 POINTs\\cW!)/%", "obj_dw_teevie_watercooler_slash_Step_0_gml_298_0");
/// CODE
    msgsetsub(0, "* (Inside the treasure chest was ~1.)/%", AP_get_location_reward_text(153));
/// END

/// REPLACE
    var itemgetstring = scr_itemget_anytype_text(500, "points");
    msgset(0, itemgetstring);
/// CODE
    AP_sendLocation(153);
/// END