/// PATCH

/// REPLACE
    choir_song[1] = audio_play_sound(choir_song[0], 90, 0);
/// CODE
    if (mus_get_name(choir_song[0]) == "church_hymn.ogg")
        choir_song[1] = audio_play_sound(choir_song[0], 90, 0);
    else
    {
        choir_song[1] = audio_play_sound(choir_song[0], 90, 1);
        AP_set_custom_looptarget(choir_song[0], choir_song[1], true);
        alarm[2] = 960;
    }
/// END