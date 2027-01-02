/// PATCH

/// PREPEND
global.screen_border_id = "None";
/// END

/// BEFORE
savecon = 0;
/// CODE
low_index = 0;
high_index = min(low_index + 9, array_length(tracklist) - 1);
/// END