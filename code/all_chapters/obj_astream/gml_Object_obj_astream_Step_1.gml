/// IMPORT
if (!variable_global_exists("AP_custom_looppoint_preview"))
    global.AP_custom_looppoint_preview = false;

if (!global.AP_ost_shuffle || (songname == origsongname && !global.AP_custom_looppoint_preview) || looptarget == -1 || loop == false)
    exit;

var looppoint_index = -1;

for (var i = 0; i < array_length(global.AP_custom_looppoint_data); i++)
{
    if (global.AP_custom_looppoint_data[i].songname == songname)
        looppoint_index = i;
}

if (looppoint_index == -1)
    exit;

if (global.AP_custom_looppoint_data[looppoint_index].enabled && snd_is_playing(looptarget))
{
    if (audio_sound_get_track_position(looptarget) >= global.AP_custom_looppoint_data[looppoint_index].looppoint)
        audio_sound_set_track_position(looptarget, 0);
}