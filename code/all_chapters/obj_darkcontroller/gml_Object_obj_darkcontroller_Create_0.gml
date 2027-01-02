/// PATCH

/// REPLACE
for (var i = 0; i < 36; i += 1)
    global.submenucoord[i] = 0;
/// CODE
for (var i = 0; i < 45; i += 1)
    global.submenucoord[i] = 0;

done_index = array_length(global.AP_custom_looppoint_data);
option_count = 6;
low_index = 0;
high_index = min(low_index + option_count - 1, done_index);
looptext_true = [];
looptext_false = [];
preview_song[0] = -1;
preview_song[1] = -1;
sndplay = false;
siner = 0;
var tempsong;
var length;

for (var i = 0; i < done_index; i++)
{
    tempsong = snd_init(global.AP_custom_looppoint_data[i].songname, false);
    length = audio_sound_length(tempsong);
    snd_free(tempsong);
    looptext_true[i] = stringset("(" + string_format(global.AP_custom_looppoint_data[i].looppoint, string_length(floor(global.AP_custom_looppoint_data[i].looppoint)), 2) + "/" + string_format(length, string_length(floor(length)), 2) + " seconds)");
    looptext_false[i] = stringset("(" + string_format(length, string_length(floor(length)), 2) + "/" + string_format(length, string_length(floor(length)), 2) + " seconds)");
}
/// END
