/// IMPORT
persistent = 1;
con = -1;
_bromide_data = -4;
_bromide_sprite = -4;
_bromide_audio = -4;
_bromide_x = 0;
_bromide_y = 0;
_bromide_y_target = 0;
_scroll_speed = 2;
_active = false;
depth = -100;
item_id = 0;
queue_id = 0;
sndplay = 0;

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
    
    if (global.chapter == 1)
        queue_id = instance_number(obj_dw_bromide) + instance_number(PROCESS_DOG);
    else if (global.chapter == 5)
        queue_id = instance_number(obj_dw_bromide) + instance_number(obj_dogcheck_ch5);
    else
        queue_id = instance_number(obj_dw_bromide) + instance_number(obj_dogcheck2);
    
    item_id = arg0;
};

use_item = function(arg0)
{
    pause_music();
    var bromide_data = new scr_get_bromide_data(arg0);
    _bromide_sprite = bromide_data.bromide_sprite;
    _bromide_audio = snd_play(bromide_data.bromide_audio, 1, 1);
    _bromide_y = 0;
    
    if (global.darkzone == 0)
        _bromide_y_target = 0 - ((sprite_get_height(_bromide_sprite) - 480) / 2);
    else
        _bromide_y_target = 0 - (sprite_get_height(_bromide_sprite) - 480);
    
    if (arg0 == 33)
        _scroll_speed = 4;
    
    if (global.darkzone == 0)
        _scroll_speed = _scroll_speed / 2;
    
    con = 0;
};
