/// IMPORT
function snd_init(arg0, arg1 = true)
{
    var _old_song = arg0;
    var _debug_file_song = undefined;
    var _new_song = arg0;
    
    if (global.AP_ost_shuffle && arg1)
    {
        if (variable_struct_exists(global.AP_ost_mapping, _old_song))
            _new_song = variable_struct_get(global.AP_ost_mapping, _old_song);
        
        if (scr_debug() && file_exists("debug.snd_init"))
        {
            var _debug_file = file_text_open_read("debug.snd_init");
            _debug_file_song = string_trim(string_trim(string(file_text_readln(_debug_file))), ["\""]);
            var _debug_file_random = string_trim(string_trim(string_lower(string(file_text_readln(_debug_file)))), ["\""]);
            
            if (_debug_file_song != "" && _debug_file_song != undefined)
            {
                _new_song = _debug_file_song;
                
                if (bool(_debug_file_random == "1" || _debug_file_random == "true"))
                {
                    if (variable_struct_exists(global.AP_ost_mapping_nongerson, _debug_file_song))
                        _new_song = variable_struct_get(global.AP_ost_mapping_nongerson, _debug_file_song);
                    else if (variable_struct_exists(global.AP_ost_mapping_main, _debug_file_song))
                        _new_song = variable_struct_get(global.AP_ost_mapping_main, _debug_file_song);
                }
            }
            else
            {
                _debug_file_song = undefined;
            }
            
            file_text_close(_debug_file);
        }
        
        global.AP_debug_last_shuffled_ost = _old_song;
        global.AP_debug_last_shuffled_ost_from_file = _debug_file_song;
        global.AP_debug_last_shuffled_ost_result = _new_song;
    }
    
    var dir = "mus/";
    
    if (global.launcher)
        dir = working_directory + "../mus/";
    
    initsongvar = dir + _new_song;
    _mystream = audio_create_stream(initsongvar);
    _astream = instance_create(0, 0, obj_astream);
    _astream.mystream = _mystream;
    _astream.songname = _new_song;
    _astream.origsongname = _old_song;
    return _mystream;
}

function sound_init(arg0)
{
    snd_init(arg0);
}
