/// PATCH

/// BEFORE
scr_init();

/// CODE
waitforconnection = 0;
if (!instance_exists(obj_archipelago_client))
    instance_create_layer(0, 0, 0, obj_archipelago_client);
/// END

/// AFTER
        if (_chapter_completed >= max_available_chapter)
            _current_state = UnknownEnum.Value_4;
    }

/// CODE
    if (obj_archipelago_client.AP_isAuthenticated() == false)
        _current_state = UnknownEnum.Value_7;
    else
        detect_no_chapters();
/// END

/// AFTER
        case UnknownEnum.Value_0:
            with (obj_screen_start)
                clean_up();
            
            break;
/// CODE
        case UnknownEnum.Value_7:
            stop_bgm();
            create_archipelago_screen();
            break;
        
        case UnknownEnum.Value_8:
            with (obj_screen_start)
                clean_up();
            
            stop_bgm();
            create_error_screen();
            break;
/// END

/// BEFORE
create_continue_screen = function()
{
/// CODE
create_archipelago_screen = function()
{
    var archipelago_text = "Would you like to change your \nMultiworld connection?";
    var yes_text = "Change connection info";
    var no_text = "Connect to Multiworld";
    var choices = [new create_choice(yes_text, UnknownEnum.Value_0), new create_choice(no_text, UnknownEnum.Value_1)];
    var choice_offset = 0;
    var start_screen = instance_create(0, 0, obj_screen_start);
    start_screen.init(id, archipelago_text, choices, choice_offset);
    start_screen.fade_in();
};

create_error_screen = function()
{
    var error_text = "WHAT INTERESTING BEHAVIOR.";
    var start_screen = instance_create(0, 0, obj_screen_start);
    start_screen.init(id, error_text);
    start_screen.fade_in();
};

detect_no_chapters = function()
{
    _current_state = UnknownEnum.Value_8;
    var max_available_chapter = UnknownEnum.Value_5;
    
    for (var chapter = 1; chapter <= max_available_chapter; chapter++)
    {
        if (global.AP_chapter_unlocked[chapter - 1] == true)
        {
            _current_state = UnknownEnum.Value_4;
            break;
        }
    }
};

/// END

/// REPLACE
            else if (event_value == UnknownEnum.Value_5)
            {
                toggle_language();
            }
            
            break;
/// CODE
            else if (event_value == UnknownEnum.Value_5)
            {
                obj_archipelago_client.AP_disconnect();
                audio_stop_all();
                audio_play_sound(snd_select, 1, false);
                game_restart();
            }
            
            break;

        case UnknownEnum.Value_7:
            if (event_value == UnknownEnum.Value_0)
            {
                if (!obj_archipelago_client.AP_isAuthenticated())
                    room_goto(PLACE_ARCHIPELAGO_CONNECT);
                else
                {
                    detect_no_chapters();
                    change_state(_current_state);
                }
            }
            else
            {
                obj_archipelago_client.AP_connect();
                alarm[0] = 30;
            }
            
            break;
/// END

/// REPLACE
    Value_6,
    Value_7
/// CODE
    Value_6,
    Value_7,
    Value_8
/// END

/// AFTER
            case os_windows:
/// CODE
                if (instance_exists(obj_archipelago_client))
                {
                    obj_archipelago_client.AP_disconnect();
                }
/// END

/// AFTER
global.is_console = scr_is_switch_os() || os_type == os_ps4 || os_type == os_ps5;
/// CODE
if (!variable_global_exists("init_vol_and_border"))
{
    global.init_vol_and_border = 1;
    global.tru_vol = 0.6;
    global.mus_vol = 0.85;
    global.sfx_vol = 1;
    global.screen_border_id = "Dynamic";
    global.screen_border_active = true;
    global.screen_border_alpha = 1;
    global.screen_border_state = 0;
    global.screen_border_dynamic_fade_id = 0;
    global.screen_border_dynamic_fade_level = 0;

    if (ossafe_file_exists("true_config.ini"))
    {
        ossafe_ini_open("true_config.ini");
        global.tru_vol = ini_read_real("AUDIO", "MASTER_VOLUME", 0.6);
        global.mus_vol = ini_read_real("AUDIO", "MUSIC_VOLUME", 0.85);
        global.sfx_vol = ini_read_real("AUDIO", "SOUND_VOLUME", 1);
        global.screen_border_id = ini_read_string("BORDER", "TYPE", "Dynamic");
        var _disable_border = global.screen_border_id == "None" || global.screen_border_id == "なし";
        scr_enable_screen_border(!_disable_border);
        ossafe_ini_close();
    }

    global.tru_vol *= (1 / 0.6);
    global.mus_vol *= (1 / 0.85);
    audio_sound_gain(snd_menumove, global.sfx_vol, 0);
    audio_sound_gain(snd_select, global.sfx_vol, 0);
    audio_sound_gain(snd_swing, global.sfx_vol, 0);
    audio_set_master_gain(0, global.tru_vol);
}
/// END

/// REPLACE
    if (global.bgm == -4 || !audio_is_playing(global.bgm))
        global.bgm = audio_play_sound(AUDIO_DRONE, 15, 1);
/// CODE
    if (global.bgm == -4 || !audio_is_playing(global.bgm))
    {
        global.bgm = audio_play_sound(AUDIO_DRONE, 15, 1);
        audio_sound_gain(global.bgm, global.mus_vol, 0);
    }
/// END

/// AFTER
    var volume = 1;
    
    if (_target_chapter == 3)
        volume = 0.7;
/// CODE
    volume *= global.sfx_vol;
/// END

/// AFTER
    var delay = round(audio_sound_length(sound_file) * room_speed);
/// CODE
    if (_target_chapter == 2)
        delay += 15;
/// END