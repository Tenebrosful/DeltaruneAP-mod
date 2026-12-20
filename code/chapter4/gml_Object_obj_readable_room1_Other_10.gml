/// PATCH

/// AFTER
        msgsetloc(0, "\\EC* (Dude^1, that's the last place we should go right now.)/%", "obj_readable_room1_slash_Other_10_gml_4082_0");
/// CODE
        
        if (global.plot >= 100 && !(global.maxhp[1] > 0 || global.maxhp[2] > 0 || global.maxhp[3] > 0))
        {
            scr_speaker("no_name");
            msgsetloc(0, "* (You should probably unlock either \\cBKris\\cW^1, \\cPSusie\\cW^1, or \\cGRalsei\\cW first.)/%", "obj_readable_room1_slash_Other_10_gml_4077_0");
        }
/// END

/// BEFORE
if (room == room_dw_castle_tv_zone_1)
/// CODE
if (room == room_dw_churchc_savepoint)
{
    scr_speaker("no_name");
    
    if (global.maxhp[1] < 1 || global.maxhp[2] < 1)
    {
        msgsetloc(0, "* (Shouldn't enter until both \\cBKris\\cW and \\cPSusie\\cW are unlocked.)/%", "obj_readable_room1_slash_Other_10_gml_4885_0");
    }
    else if (global.customflags[33] == 1)
    {
        msgsetloc(0, "* (The door doesn't seem to be locked with a combination lock.)/", "obj_readable_room1_slash_Other_10_gml_4885_0");
        msgnextloc("* (You could walk in^1, but you are too busy admiring the door frame.)/%", "obj_readable_room1_slash_Other_10_gml_4886_0");
    }
    else if (global.AP_secret_bosses_mandatory && !global.customflags[global.custom_flags_indexes.gerson_fought])
    {
        scr_speaker("susie")
        msgsetloc(0, "\\EA* Hey Kris^1, remember that one legendary axe?/", "obj_readable_room1_slash_Other_10_gml_4885_0");
        msgnextloc("\\EA* We should get it first^1. It looked really cool./%", "obj_readable_room1_slash_Other_10_gml_4885_0")
    }
    else if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.ALL_RECRUITS && !AP_all_recruits_acquired())
    {
        msgsetloc(0, "* (The door looks like it wants you to have friends.)/", "obj_readable_room1_slash_Other_10_gml_4885_0");
        msgnextloc("* (It'll open once you recruit all enemies.)/%", "obj_readable_room1_slash_Other_10_gml_4886_0");
    }
    else if (global.AP_macguffin_required[global.chapter - 1] > 0)
    {
        msgsetloc(0, "* (The door seems to be locked with a combination lock.)/", "obj_readable_room1_slash_Other_10_gml_4885_0");
        
        if (global.MacGuffin_count >= global.AP_macguffin_required[global.chapter - 1])
        {
            msgnextloc("* (Luckily, you have enough Combination Lock Digits to unlock this.)/%", "obj_readable_room1_slash_Other_10_gml_4886_0");
            global.customflags[33] = 1;
        }
        else
        {
            msgnextloc("* (Looks like you need more \\cYCombination Lock Digits\\cW...)/%", "obj_readable_room1_slash_Other_10_gml_4886_0");
        }
    }
    else
    {
        skip = 1
        global.customflags[33] = 1;
    }
}

if (room == room_dw_church_darkmaze && x == 1240 && y == 800)
{
    scr_speaker("ralsei");
    msgsetloc(0, "\\E4* This light..^1. Someone must have opened the door slightly./", "obj_readable_room1_slash_Other_10_gml_4848_0");
    msgnextloc("\\E0* You two could exit to the Light World if you wanted to./", "obj_readable_room1_slash_Other_10_gml_4850_0");
    scr_anyface_next("susie", "C");
    msgnextloc("\\EC* Dunno if we have the time to leave./", "obj_readable_room1_slash_Other_10_gml_4852_0");
    msgnextloc("\\EC* The Knight's here^1, and Toriel could be in trouble./", "obj_readable_room1_slash_Other_10_gml_4852_0");
    scr_anyface_next("no_name", 0);
    msgnextloc("* (You stare at Susie like a dog pleading to go outside.)/", "obj_readable_room1_slash_Other_10_gml_4852_0");
    scr_anyface_next("susie", "K");
    msgnextloc("\\EK* Jeez^1, fine^1. If you wanna go to Castle Town^1, we can./", "obj_readable_room1_slash_Other_10_gml_4852_0");
    msgnextloc("\\E4* But that's it^1. And let's try not to stall too long./%", "obj_readable_room1_slash_Other_10_gml_4852_0");
    global.customflags[global.custom_flags_indexes.discovered_ch4_leave_dw] = 1;
}

/// END

/// REPLACE
        if (extflag == "skip_intro")
        {
            global.msc = 1455;
            scr_text(global.msc);
        }
/// CODE
        if (extflag == "skip_intro")
        {
            if (global.plot < 40)
            {
                global.msc = 1455;
                scr_text(global.msc);
            }
            else
            {
                global.msc = 2004;
                scr_text(global.msc);
            }
        }
/// END