/// PATCH

/// PREPEND
if (global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
    global.flag[915] = 20;
/// END

/// REPLACE
    can_sleep = global.tempflag[41] == 1 && !scr_sideb_active();
/// CODE
    can_sleep = true;
/// END

/// REPLACE
else
{
    instance_destroy();
}
/// CODE
else if (global.plot >= 40 && global.plot < 105)
{
    global.customflags[global.custom_flags_indexes.light_world_reminder] = 1;
    skip_intro = false;
    skip_intro_con = 0;
    sparkle_marker = -4;
    sparkle_readable = -4;
    blackall = -4;
}
else
{
    instance_destroy();
}
/// END