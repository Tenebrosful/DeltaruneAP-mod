/// IMPORT
persistent = true;
_init = false;

init = function()
{
    scr_controls_default();
    
    if (file_exists("true_config.ini"))
    {
        ini_open("true_config.ini");
        var _readval = 0;
        
        for (var i = 0; i < 10; i += 1)
        {
            _readval = ini_read_real("KEYBOARD_CONTROLS", string(i), -1);
            
            if (_readval != -1)
                global.input_k[i] = _readval;
        }
        
        for (var i = 0; i < 10; i += 1)
        {
            _readval = ini_read_real("GAMEPAD_CONTROLS", string(i), -1);
            
            if (_readval != -1)
                global.input_g[i] = _readval;
        }
        
        ini_close();
    }
    
    for (var i = 0; i < 10; i += 1)
    {
        global.input_pressed[i] = 0;
        global.input_held[i] = 0;
        global.input_released[i] = 0;
    }
    
    _init = true;
};
