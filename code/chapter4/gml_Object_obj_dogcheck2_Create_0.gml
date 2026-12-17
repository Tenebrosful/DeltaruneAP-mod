/// PATCH

/// REPLACE
global.currentsong[0] = snd_init("annoying_prophecy.ogg");
global.currentsong[1] = mus_loop(global.currentsong[0]);
/// CODE
global.currentsong[0] = snd_init("annoying_prophecy.ogg", false);
global.currentsong[1] = mus_loop(global.currentsong[0]);
mus_volume(global.currentsong[1], 0, 0);
global.AP_music[0] = snd_init("annoying_prophecy.ogg");
global.AP_music[1] = mus_loop(global.currentsong[0]);
/// END