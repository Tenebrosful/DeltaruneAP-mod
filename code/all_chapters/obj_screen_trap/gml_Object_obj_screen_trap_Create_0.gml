/// IMPORT
trapdarkmultiplier = ((trap && global.darkzone) ? 2 : 1);
con = -1;
item_id = 0;
queue_id = 0;
sndplay = 0;

if (trap)
{
    persistent = true;
    visible = 0;
    depth = -1000;
}

pause_music = function()
{
    if (snd_is_playing(global.currentsong[1]))
    {
        sndplay = 1;
        audio_pause_sound(global.currentsong[1]);
    }
    
    if (snd_is_playing(global.AP_music[1]))
    {
        sndplay = 2;
        audio_pause_sound(global.AP_music[1]);
    }
};

resume_music = function()
{
    if (sndplay >= 1)
        audio_resume_sound(global.currentsong[1]);
    
    if (sndplay == 2)
        audio_resume_sound(global.AP_music[1]);
};

queue = function(arg0)
{
    con = -2;
    
    for (var i = 0; i < instance_number(obj_screen_trap); i++)
    {
        with (instance_find(obj_screen_trap, i))
        {
            if (trap == true)
                other.queue_id++
        }
    }
    
    item_id = arg0;
};
