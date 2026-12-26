/// IMPORT
persistent = 1;
_bromide_data = -4;
_bromide_sprite = -4;
_bromide_audio = -4;
_bromide_x = 0;
_bromide_y = 0;
_bromide_y_target = 0;
_scroll_speed = 2;
_active = false;
event_inherited();
trapdarkmultiplier = ((trap && global.darkzone) ? 1 : 2);

use_item = function(arg0)
{
    pause_music();
    var bromide_data = new scr_get_bromide_data(arg0);
    visible = 1;
    _bromide_sprite = bromide_data.bromide_sprite;
    _bromide_audio = snd_play(bromide_data.bromide_audio, 1, 1);
    _bromide_y = 0;
    _bromide_y_target = 0 - ((sprite_get_height(_bromide_sprite) - 480) / trapdarkmultiplier);
    
    if (arg0 == 33)
        _scroll_speed = 4;
    
    _scroll_speed /= trapdarkmultiplier;
    con = 0;
};
