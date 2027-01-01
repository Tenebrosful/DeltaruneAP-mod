/// IMPORT
if (!global.AP_ost_shuffle || songname == origsongname || looptarget == -1 || loop == false)
    exit;

var looppoint_index = -1;

for (var i = 0; i < array_length(global.AP_custom_looppoint_data); i++)
{
    if (global.AP_custom_looppoint_data[i][0] == songname)
        looppoint_index = i;
}

if (looppoint_index == -1)
    exit;

if (!global.AP_custom_looppoint_data[looppoint_index][2] && snd_is_playing(looptarget))
{
    if (audio_sound_get_track_position(looptarget) >= global.AP_custom_looppoint_data[looppoint_index][1])
        audio_sound_set_track_position(looptarget, 0);
}