/// PATCH

/// REPLACE
    track1 = snd_init(track1_id);
    track2 = snd_init(track2_id);
/// CODE
    track1 = snd_init(track1_id, false);
    track2 = snd_init(track2_id, false);
/// END

/// REPLACE
if (up_p())
    {
        if (selection > 0)
            selection--;
        else
            selection = array_length(tracklist) - 1;
        
        snd_play(snd_menumove);
    }
    
    if (down_p())
    {
        if (selection < (array_length(tracklist) - 1))
            selection++;
        else
            selection = 0;
        
        snd_play(snd_menumove);
    }
/// CODE
    if (up_p())
    {
        if (selection > 0)
        {
            selection--;
            
            if (selection < low_index)
            {
                low_index = max(selection, 0);
                high_index = min(low_index + 9, array_length(tracklist) - 1);
            }
        }
        else
        {
            selection = array_length(tracklist) - 1;
            high_index = array_length(tracklist) - 1;
            low_index = max(high_index - 9, 0);
        }
        
        snd_play(snd_menumove);
    }
    
    if (down_p())
    {
        if (selection < array_length(tracklist) - 1)
        {
            selection++;
            
            if (selection > high_index)
            {
                high_index = min(selection, array_length(tracklist) - 1);
                low_index = max(high_index - 9, 0);
            }
        }
        else
        {
            selection = 0;
            low_index = 0;
            high_index = min(low_index + 9, array_length(tracklist) - 1);
        }
        
        snd_play(snd_menumove);
    }
/// END