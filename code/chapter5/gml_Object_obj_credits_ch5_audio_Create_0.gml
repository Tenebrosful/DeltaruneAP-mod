/// PATCH

/// REPLACE
song1 = mus_play(song0);
/// CODE
if (mus_get_name(song0) == "ch5_credits.ogg")
    song1 = mus_play(song0);
else
    song1 = mus_loop(song0);
/// END

/// REPLACE
    else if (arg0 == "credits_finished")
    {
        clean_up();
    }
};

clean_up = function()
{
    persistent = 0;
    instance_destroy();
};
/// CODE
};

clean_up = function()
{
    if (mus_get_name(song0) != "ch5_credits.ogg")
        mus_volume(song1, 0, 80);
    
    persistent = 0;
    instance_destroy();
};
/// END