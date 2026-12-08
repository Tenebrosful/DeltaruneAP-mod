/// IMPORT
if (looptarget == -1 || loop == false || !global.AP_ost_shuffle)
    exit;

var looppoint_index = -1;
var looppoint_enabled = false;

for (var i = 0; i < array_length(global.AP_custom_looppoint_data[0]); i++)
{
    if (global.AP_custom_looppoint_data[0][i] == songname)
        looppoint_index = i;
}

if (looppoint_index == -1)
    exit;

if (global.AP_custom_looppoint_data[2][looppoint_index] = true)
    looppoint_enabled = true;

if (looppoint_enabled == false)
    exit;

if (global.AP_ost_shuffle)
{
    if (snd_is_playing(looptarget))
    {
        if (audio_sound_get_track_position(looptarget) >= global.AP_custom_looppoint_data[1][looppoint_index])
        {
            audio_sound_set_track_position(looptarget, 0);
        }
    }
}