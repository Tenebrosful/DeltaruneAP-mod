/// PATCH

/// AFTER
                scr_controls_default();
/// CODE
                if (file_exists("true_config.ini"))
                {
                    ini_open("true_config.ini");
                    
                    for (var i = 0; i < 10; i++)
                    {
                        readval = ini_read_real("KEYBOARD_CONTROLS", string(i), -1);
                        
                        if (readval != -1)
                            global.input_k[i] = readval;
                    }
                    
                    for (var i = 0; i < 10; i++)
                    {
                        readval = ini_read_real("GAMEPAD_CONTROLS", string(i), -1);
                        
                        if (readval != -1)
                            global.input_g[i] = readval;
                    }
                    
                    var readval = ini_read_real("SHOULDERLB_REASSIGN", "SHOULDERLB_REASSIGN", gamepad_shoulderlb_reassign);
                    
                    if (readval != -1)
                        gamepad_shoulderlb_reassign = readval;
                    
                    global.button0 = global.input_g[4];
                    global.button1 = global.input_g[5];
                    global.button2 = global.input_g[6];
                    ini_close();
                }
/// END