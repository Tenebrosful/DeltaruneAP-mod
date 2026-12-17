/// PATCH

/// REPLACE
SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG = snd_init("dogcheck.ogg");
mus_loop_ext(SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG, 1, 0.9 + random(0.1));
/// CODE
var pitch = 0.9 + random(0.1);
SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG = snd_init("dogcheck.ogg", false);
mus_loop_ext(SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG, 0, pitch);
SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG_2 = snd_init("dogcheck.ogg");
mus_loop_ext(SONG_THAT_EMERGES_FROM_A_SLEEPING_DOG_2, 1, pitch);
/// END