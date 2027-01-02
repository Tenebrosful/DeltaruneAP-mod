/// PATCH

/// REPLACE
                scr_speaker("no_name");
                msgsetloc(0, "* You^1, uh..^1. won.../", "obj_npc_dojo_slash_Step_0_gml_69_0");
                msgnextloc("* .../", "obj_npc_dojo_slash_Step_0_gml_70_0");
                msgnextloc("* Hope you had fun^1, boss./%", "obj_npc_dojo_slash_Step_0_gml_71_0");
/// CODE
                scr_speaker("no_name");
                msgsetloc(0, "* You^1, uh..^1. won.../", "obj_npc_dojo_slash_Step_0_gml_69_0");
                msgnextloc("* .../", "obj_npc_dojo_slash_Step_0_gml_70_0");
                msgnextloc("* Well^1, as promised^1, here is your reward!/", "obj_npc_dojo_slash_Step_0_gml_46_0");
                msgnextloc(string("* You got {0}./%", AP_get_location_reward_text(266)), "obj_npc_dojo_slash_Step_0_gml_51_0");
                scr_msgfunc(function()
                {
                    AP_sendLocation(266);
                    snd_play(snd_item);
                });
/// END