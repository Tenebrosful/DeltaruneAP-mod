/// PATCH

/// REPLACE
                var itemget = scr_itemget_anytype_text(2, "item");
                scr_speaker("no_name");
                msgsetloc(0, "* (You found a ReviveMint!)/", "obj_queenart_red_slash_Other_10_gml_91_0");
                msgnext(itemget);
/// CODE
                AP_sendLocation(79);
                scr_speaker("no_name");
                msgsetsubloc(0, "* (You found ~1!)/%", AP_get_location_reward_text(79), "obj_queenart_red_slash_Other_10_gml_91_0");
/// END