/// IMPORT
con = 0
if (global.customflags[global.custom_flags_indexes.gimme_noelle])
{
    scr_losechar();
    scr_setparty(0, 0, 1);
    global.customflags[global.custom_flags_indexes.gimme_noelle] = 0;
}

if (global.customflags[global.custom_flags_indexes.discovered_ch2_leave_dw])
    instance_destroy();
