/// PATCH

/// REPLACE
if (con == 0 && obj_mainchara.x >= 410 && global.interact == 0 && !d_ex())
{
    con = 1;
    alarm[0] = 1;
    global.interact = 1;
}
/// CODE
if (con == 0 && obj_mainchara.x >= 410 && global.interact == 0 && !d_ex())
{
    con = 1;
    alarm[0] = 1;
    global.interact = 1;
}

if (con == 150 && !d_ex())
{
    con = 0;
    global.interact = 0;
}
/// END

/// REPLACE
    if (scr_flag_get(1548) == 1)
    {
        c_speaker("susie");
        c_msgsetloc(0, "\\E6* Damn..^1. so this is the Magic Axe^1, huh./%", "obj_dw_church_arena_slash_Step_0_gml_54_0");
        c_talk_wait();
    }
    else
    {
        c_speaker("susie");
        c_msgsetloc(0, "\\E6* Damn..^1. I dunno what this axe is^1, but it looks awesome!/%", "obj_dw_church_arena_slash_Step_0_gml_59_0");
        c_talk_wait();
    }
    
    c_customfunc(function()
    {
        fanfare[0] = snd_init("fanfare.ogg");
        fanfare[1] = mus_play(fanfare[0]);
    });
    c_var_instance(id, "axe_hover", true);
    c_var_instance(axe_marker, "image_index", 1);
/// CODE
    apdata = AP_get_location_reward_data(206)
    if (apdata.playerName == "Yourself")
        apdata.playerName = "Your";
    c_customfunc(function()
    {
        AP_sendHint(206);
    });
    if (scr_flag_get(1548) == 1)
    {
        c_speaker("susie");
        
        if (string_count("Ax", apdata.itemName) < 1)
        {
            c_msgsetloc(0, "\\E6* Damn..^1. so this is the Magic Axe^1, huh./", "obj_dw_church_arena_slash_Step_0_gml_54_0");
            c_msgnextloc("\\E3* ..^1. Doesn't really look much like an axe^1, but I'll take it./%", "obj_dw_church_arena_slash_Step_0_gml_54_0");
        }
        else
        {
            c_msgsetloc(0, "\\E6* Damn..^1. so this is the Magic Axe^1, huh./%", "obj_dw_church_arena_slash_Step_0_gml_54_0");
        }
        
        c_talk_wait();
    }
    else
    {
        c_speaker("susie");
        c_msgsetloc(0, "\\E6* Damn..^1. I dunno what this thing is^1, but it looks awesome!/%", "obj_dw_church_arena_slash_Step_0_gml_59_0");
        c_talk_wait();
    }
    
    c_customfunc(function()
    {
        fanfare[0] = snd_init("fanfare.ogg");
        fanfare[1] = mus_play(fanfare[0]);
    });
    c_var_instance(id, "axe_hover", true);
/// END

/// REPLACE
    c_msgsetloc(0, "* (You got the%%", "obj_dw_church_arena_slash_Step_0_gml_85_0");
/// CODE
    c_msgsetloc(0, string("* (You got {0}%%", apdata.playerName), "obj_dw_church_arena_slash_Step_0_gml_85_0");
/// END

/// REPLACE
    
    if (!scr_keyitemcheck(13))
        scr_keyitemget(13);
    
    scr_get_shadow_crystal(global.chapter);
    scr_itemget_anytype(52, "weapon");
/// CODE
    noroom = 0;
/// END

/// REPLACE
    c_msgsetloc(0, "* (JusticeAxe was added to your WEAPONS.)/%", "obj_dw_church_arena_slash_Step_0_gml_1193_0");
/// CODE
    c_msgsetloc(0, string("* (Susie got {0}.)/%", AP_get_location_reward_text(206)), "obj_dw_church_arena_slash_Step_0_gml_1193_0");
/// END

/// REPLACE
    c_msgnextloc("* (ShadowCrystal was added to your KEY ITEMS.)/%", "obj_dw_church_arena_slash_Step_0_gml_1250_0");
/// CODE
    c_msgnextloc(string("* (Susie got {0}.)/%", AP_get_location_reward_text(207)), "obj_dw_church_arena_slash_Step_0_gml_1250_0");
/// END

/// REPLACE
    c_msgsetloc(0, "\\E9* Heheh. That's what I was hoping./%", "obj_dw_church_arena_slash_Step_0_gml_1774_0");
    c_talk_wait();
/// CODE
    c_msgsetloc(0, "\\E9* Heheh. That's what I was hoping./", "obj_dw_church_arena_slash_Step_0_gml_1774_0");
    
    if (global.customflags[global.custom_flags_indexes.ap_prophecy_viewed] == 1)
    {
        c_msgnextloc("\\E0* .../", "obj_dw_church_arena_slash_Step_0_gml_1701_0");
        c_msgnextloc("\\EA* Suppose you wanna go send these off^1, Kris./", "obj_dw_church_arena_slash_Step_0_gml_1701_0");
        c_msgnextloc("\\ER* This thing is cool^1, sure^1, but I don't need it./", "obj_dw_church_arena_slash_Step_0_gml_1701_0");
        c_msgnextloc("\\ES* I've shown how cool I am by beating that guy^1, y'know?/", "obj_dw_church_arena_slash_Step_0_gml_1701_0");
        c_msgnextloc("\\E2* Here you go./%", "obj_dw_church_arena_slash_Step_0_gml_1701_0");
    }
    
    c_facenext("no_name", 0);
    c_msgnextloc("* (You got Susie's checks.)/%", "obj_dw_church_arena_slash_Step_0_gml_1250_0");
    c_talk();
    
    if (global.customflags[global.custom_flags_indexes.ap_prophecy_viewed] == 1)
        c_wait_box(7);
    else
        c_wait_box(2);
    
    c_snd_play(snd_item);
    c_customfunc(function()
    {
        AP_sendLocation([206, 207]);
    });
    c_wait_talk();
    global.customflags[global.custom_flags_indexes.gerson_fought] = true;
/// END
