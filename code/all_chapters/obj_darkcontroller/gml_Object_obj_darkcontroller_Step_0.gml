/// PATCH

#if CHAPTER_1
/// REPLACE
                if (global.submenucoord[global.submenu] < 47 && _down_pressed == 1)
/// CODE
                if (global.submenucoord[global.submenu] < __equipmenumax && _down_pressed == 1)
/// END

/// REPLACE
                        if (global.submenucoord[global.submenu] > (pagemax[0] + 5) && pagemax[0] < 6)
/// CODE
                        if (global.submenucoord[global.submenu] > (pagemax[0] + 5) && pagemax[0] < __equipmenumax)
/// END

/// REPLACE
                        if (global.submenucoord[global.submenu] > (pagemax[1] + 5) && pagemax[1] < 6)
/// CODE
                        if (global.submenucoord[global.submenu] > (pagemax[1] + 5) && pagemax[1] < __equipmenumax)
/// END
#endif

#if !CHAPTER_1
/// REPLACE
                var __equipmenumax = 47;
/// CODE
/// END
#endif

/// AFTER
    if (global.menuno == 2)
    {
        if (global.submenu == 12 || global.submenu == 13 || global.submenu == 14)
        {
/// CODE
            var __equipmenumax;
            
            if (global.submenu == 12)
                __equipmenumax = #GetMaxWeapon() - 1;
            else if (global.submenu == 13 || global.submenu == 14)
                __equipmenumax = #GetMaxArmor() - 1;
/// END

/// REPLACE
#if CHAPTER_1
        if (global.submenu == 30)
        {
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = 1;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = 0;
            }
            
            if (down_p())
            {
                movenoise = 1;
                global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > 6)
                    global.submenucoord[30] = 6;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;
                
                if (global.submenucoord[30] == 1)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                if (global.submenucoord[30] == 2)
                {
                    if (global.flag[8] == 0)
                        global.flag[8] = 1;
                    else
                        global.flag[8] = 0;
                }
                
                if (global.is_console)
                {
                    if (global.submenucoord[30] == 3)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.disable_border)
                        {
                            selectnoise = 0;
                        }
                        else
                        {
                            global.submenu = 36;
                            check_border = 1;
                            border_select = 0;
                        }
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                        m_quit = 1;
                }
                else
                {
                    if (global.submenucoord[30] == 3)
                    {
                        with (obj_time)
                            fullscreen_toggle = 1;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                        m_quit = 1;
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }
        
        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] < 1)
                        global.flag[15] += 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] < 1)
                        global.flag[16] += 0.05;
                }
                
                if (global.submenu == 33)
                {
                    if (global.flag[17] < 1)
                        global.flag[17] += 0.02;
                    
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] > 0)
                        global.flag[15] -= 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] > 0)
                        global.flag[16] -= 0.05;
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    
                    if (global.flag[17] >= 0.02)
                        global.flag[17] -= 0.02;
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                snd_free_all();
                var lastfade = instance_create(__view_get(e__VW.XView, 0), __view_get(e__VW.YView, 0), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = __view_get(e__VW.XView, 0) - 20;
                lastfade.y = __view_get(e__VW.YView, 0) - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;
            }
            
            if (global.submenucoord[34] >= 50)
                game_restart_true();
        }
#elsif CHAPTER_2
        if (global.submenu == 30)
        {
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = 1;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = 0;
            }
            
            if (down_p())
            {
                movenoise = 1;
                global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > 6)
                    global.submenucoord[30] = 6;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;
                
                if (global.submenucoord[30] == 1)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                if (global.submenucoord[30] == 2)
                {
                    if (global.flag[8] == 0)
                        global.flag[8] = 1;
                    else
                        global.flag[8] = 0;
                }
                
                if (global.is_console)
                {
                    if (global.submenucoord[30] == 3)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (room == room_dw_mansion_krisroom && global.plot <= 100)
                            global.disable_border = true;
                        
                        if (global.disable_border)
                        {
                            selectnoise = 0;
                        }
                        else
                        {
                            global.submenu = 36;
                            check_border = 1;
                            border_select = 0;
                        }
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
                else
                {
                    if (global.submenucoord[30] == 3)
                    {
                        with (obj_time)
                            fullscreen_toggle = 1;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }
        
        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] < 1)
                        global.flag[15] += 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] < 1)
                        global.flag[16] += 0.05;
                }
                
                if (global.submenu == 33)
                {
                    if (global.flag[17] < 1)
                        global.flag[17] += 0.02;
                    
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] > 0)
                        global.flag[15] -= 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] > 0)
                        global.flag[16] -= 0.05;
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    
                    if (global.flag[17] >= 0.02)
                        global.flag[17] -= 0.02;
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                global.chapter_return = 2;
                snd_free_all();
                var lastfade = instance_create(camerax(), cameray(), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = camerax() - 20;
                lastfade.y = cameray() - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;
            }
            
            if (global.submenucoord[34] >= 50)
                game_restart_true();
        }
#elsif CHAPTER_3 || CHAPTER_4
        if (global.submenu == 30)
        {
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = 1;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = 0;
            }
            
            if (down_p())
            {
                movenoise = 1;
                global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > 6)
                    global.submenucoord[30] = 6;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;
                
                if (global.submenucoord[30] == 1)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                if (global.submenucoord[30] == 2)
                {
                    if (global.flag[8] == 0)
                        global.flag[8] = 1;
                    else
                        global.flag[8] = 0;
                }
                
                if (global.is_console)
                {
                    if (global.submenucoord[30] == 3)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.disable_border)
                        {
                            selectnoise = 0;
                        }
                        else
                        {
                            global.submenu = 36;
                            check_border = 1;
                            border_select = 0;
                        }
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
                else
                {
                    if (global.submenucoord[30] == 3)
                    {
                        with (obj_time)
                            fullscreen_toggle = 1;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.flag[11] == 0)
                            global.flag[11] = 1;
                        else
                            global.flag[11] = 0;
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }
        
        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] < 1)
                        global.flag[15] += 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] < 1)
                        global.flag[16] += 0.05;
                }
                
                if (global.submenu == 33)
                {
                    if (global.flag[17] < 1)
                        global.flag[17] += 0.02;
                    
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] > 0)
                        global.flag[15] -= 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] > 0)
                        global.flag[16] -= 0.05;
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    
                    if (global.flag[17] >= 0.02)
                        global.flag[17] -= 0.02;
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                snd_free_all();
                var lastfade = instance_create(camerax(), cameray(), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = camerax() - 20;
                lastfade.y = cameray() - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;
                
                with (obj_border_controller)
                    hide_border(0.05);
            }
            
            if (global.submenucoord[34] >= 50)
                game_restart_true();
        }
#elsif CHAPTER_5
        if (global.submenu == 30)
        {
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = 1;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = 0;
            }
            
            if (down_p())
            {
                movenoise = 1;
                global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > 6)
                    global.submenucoord[30] = 6;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;
                
                if (global.submenucoord[30] == 1)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                if (global.submenucoord[30] == 2)
                {
                    var simplyvfx = true;
                    
                    if (global.chapter == 5)
                        simplyvfx = false;
                    
                    if (simplyvfx)
                    {
                        global.flag[8] = !global.flag[8];
                    }
                    else
                    {
                        var __menuOpt = 0;
                        
                        if (global.flag[24] == 1)
                            __menuOpt = 1;
                        
                        if (__menuOpt == 0)
                        {
                            if (global.flag[1391] == 1)
                                global.flag[1391] = 2;
                            else
                                global.flag[1391] = 1;
                            
                            show_debug_message_concat("global.flag[1391]=", global.flag[1391]);
                        }
                        
                        if (__menuOpt == 1)
                        {
                            global.flag[25] = !global.flag[25];
                            show_debug_message_concat("global.flag[25]=", global.flag[25]);
                        }
                    }
                }
                
                if (global.is_console)
                {
                    if (global.submenucoord[30] == 3)
                    {
                        if (global.chapter == 5 && global.tempflag[52] == 1)
                            global.flag[1392] = !global.flag[1392];
                        else
                            global.flag[11] = !global.flag[11];
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.disable_border)
                        {
                            selectnoise = 0;
                        }
                        else
                        {
                            global.submenu = 36;
                            check_border = 1;
                            border_select = 0;
                        }
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
                else
                {
                    if (global.submenucoord[30] == 3)
                    {
                        with (obj_time)
                            fullscreen_toggle = 1;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.chapter == 5 && global.tempflag[52] == 1)
                            global.flag[1392] = !global.flag[1392];
                        else
                            global.flag[11] = !global.flag[11];
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }
        
        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] < 1)
                        global.flag[15] += 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] < 1)
                        global.flag[16] += 0.05;
                }
                
                if (global.submenu == 33)
                {
                    if (global.flag[17] < 1)
                        global.flag[17] += 0.02;
                    
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] > 0)
                        global.flag[15] -= 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] > 0)
                        global.flag[16] -= 0.05;
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    
                    if (global.flag[17] >= 0.02)
                        global.flag[17] -= 0.02;
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                snd_free_all();
                var lastfade = instance_create(camerax(), cameray(), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = camerax() - 20;
                lastfade.y = cameray() - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;
                
                with (obj_border_controller)
                    hide_border(0.05);
            }
            
            if (global.submenucoord[34] >= 50)
                game_restart_true();
        }
#else
        if (global.submenu == 30)
        {
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = 1;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = 0;
            }
            
            if (down_p())
            {
                movenoise = 1;
                global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > 6)
                    global.submenucoord[30] = 6;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;
                
                if (global.submenucoord[30] == 1)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                if (global.submenucoord[30] == 2)
                {
                    var simplyvfx = true;
                    
                    if (global.chapter == 5)
                        simplyvfx = false;
                    
                    if (simplyvfx)
                    {
                        global.flag[8] = !global.flag[8];
                    }
                    else
                    {
                        var __menuOpt = 0;
                        
                        if (global.flag[24] == 1)
                            __menuOpt = 1;
                        
                        if (__menuOpt == 0)
                        {
                            if (global.flag[1391] == 1)
                                global.flag[1391] = 2;
                            else
                                global.flag[1391] = 1;
                            
                            show_debug_message_concat("global.flag[1391]=", global.flag[1391]);
                        }
                        
                        if (__menuOpt == 1)
                        {
                            global.flag[25] = !global.flag[25];
                            show_debug_message_concat("global.flag[25]=", global.flag[25]);
                        }
                    }
                }
                
                if (global.is_console)
                {
                    if (global.submenucoord[30] == 3)
                    {
                        if (global.chapter == 5 && global.tempflag[52] == 1)
                            global.flag[1392] = !global.flag[1392];
                        else
                            global.flag[11] = !global.flag[11];
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.disable_border)
                        {
                            selectnoise = 0;
                        }
                        else
                        {
                            global.submenu = 36;
                            check_border = 1;
                            border_select = 0;
                        }
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
                else
                {
                    if (global.submenucoord[30] == 3)
                    {
                        with (obj_time)
                            fullscreen_toggle = 1;
                    }
                    
                    if (global.submenucoord[30] == 4)
                    {
                        if (global.chapter == 5 && global.tempflag[52] == 1)
                            global.flag[1392] = !global.flag[1392];
                        else
                            global.flag[11] = !global.flag[11];
                    }
                    
                    if (global.submenucoord[30] == 5)
                        global.submenu = 34;
                    
                    if (global.submenucoord[30] == 6)
                    {
                        m_quit = 1;
                        cancelnoise = 1;
                    }
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }
        
        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] < 1)
                        global.flag[15] += 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] < 1)
                        global.flag[16] += 0.05;
                }
                
                if (global.submenu == 33)
                {
                    if (global.flag[17] < 1)
                        global.flag[17] += 0.02;
                    
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    
                    if (global.flag[15] > 0)
                        global.flag[15] -= 0.05;
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    
                    if (global.flag[16] > 0)
                        global.flag[16] -= 0.05;
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    
                    if (global.flag[17] >= 0.02)
                        global.flag[17] -= 0.02;
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                snd_free_all();
                var lastfade = instance_create(camerax(), cameray(), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = camerax() - 20;
                lastfade.y = cameray() - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;
                
                with (obj_border_controller)
                    hide_border(0.05);
            }
            
            if (global.submenucoord[34] >= 50)
                game_restart_true();
        }
#endif
/// CODE
        if (global.submenu == 30)
        {
            max_index = 20;
            sndbuffer = 0;
            m_quit = 0;
            
            if (up_p())
            {
                movenoise = true;
                global.submenucoord[30] -= 1;
                
                if (global.submenucoord[30] < 0)
                    global.submenucoord[30] = max_index;
            }
            
            if (down_p())
            {
                movenoise = true;

                if (global.submenucoord[30] == 9)
                  global.submenucoord[30] = max_index;
                else
                  global.submenucoord[30] += 1;
                
                if (global.submenucoord[30] > max_index)
                    global.submenucoord[30] = 0;
            }

            if (left_p() || right_p())
            {
              movenoise = true;

              if (global.submenucoord[30] < 10)
                global.submenucoord[30] += 10;
              else
                global.submenucoord[30] -= 10;
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                // Master Volume
                if (global.submenucoord[30] == 0)
                    global.submenu = 33;

                // Music Volume
                if (global.submenucoord[30] == 1)
                    global.submenu = 32;

                // SFX Volume
                if (global.submenucoord[30] == 2)
                    global.submenu = 31;
                
                // Controls
                if (global.submenucoord[30] == 3)
                {
                    global.submenu = 35;
                    global.submenucoord[35] = 0;
                    control_select_con = 0;
                    control_flash_timer = 0;
                }
                
                // Simplify VFX
                if (global.submenucoord[30] == 4)
                {
                    global.flag[8] = !global.flag[8]
                    ini_open("true_config.ini");
                    ini_write_real("VISUAL", "SIMPLIFY_VFX", global.flag[8]);
                    ini_close();
                }

                // Disable Shakes
                if (global.submenucoord[30] == 5)
                {
                    global.flag[12] = !global.flag[12]
                    ini_open("true_config.ini");
                    ini_write_real("VISUAL", "DISABLE_SHAKES", global.flag[12]);
                    ini_close();
                }

                // Fullscreen
                if (global.submenucoord[30] == 6)
                {
                    with (obj_time)
                        fullscreen_toggle = true;
                }

                // Auto-run
                if (global.submenucoord[30] == 7)
                {
                    global.flag[11] = !global.flag[11]
                    ini_open("true_config.ini");
                    ini_write_real("CONTROL", "AUTO_RUN", global.flag[11]);
                    ini_close();
                }

                if (global.chapter == 5)
                {
                    // Voice Clips
                    if (global.submenucoord[30] == 8)
                    {
                        if (global.flag[1391] == 1)
                            global.flag[1391] = 2;
                        else
                            global.flag[1391] = 1;
                        
                        ini_open("true_config.ini");
                        ini_write_real("AUDIO", "VOICE_CLIPS", global.flag[1391]);
                        ini_close();
                    }

                    // Feather
                    if (global.submenucoord[30] == 9)
                    {
                        global.flag[25] = !global.flag[25]
                        ini_open("true_config.ini");
                        ini_write_real("CONTROL", "FEATHER", global.flag[25]);
                        ini_close();
                    }

                }

                // Border
                if (global.submenucoord[30] == 10)
                {
                    if (global.chapter == 2)
                    {
                        if (room == room_dw_mansion_krisroom && global.plot <= 100)
                            global.disable_border = true;
                    }
                    
                    if (global.disable_border || !window_get_fullscreen())
                    {
                        selectnoise = 0;
                        snd_play(snd_cantselect)
                    }
                    else
                    {
                        global.submenu = 36;
                        check_border = 1;
                        border_select = 0;
                    }
                }

                // Item balancing
                if (global.submenucoord[30] == 11)
                {
                    global.AP_balancing = !global.AP_balancing;
                    ini_open(AP_get_save_folder_prefix() + "settings_override.ini");
                    ini_write_real("ARCHIPELAGO", "ITEM_BALANCING", global.AP_balancing);
                    ini_close();
                }

                // Deathlink
                if (global.submenucoord[30] == 12)
                {
                    global.AP_deathlink = !global.AP_deathlink;
                    ini_open(AP_get_save_folder_prefix() + "settings_override.ini");
                    ini_write_real("ARCHIPELAGO", "DEATH_LINK", global.AP_deathlink);
                    ini_close();
                    obj_archipelago_client.AP_updateTags();
                }

                // Damagelink
                if (global.submenucoord[30] == 13)
                {
                    global.AP_damagelink = !global.AP_damagelink;
                    ini_open(AP_get_save_folder_prefix() + "settings_override.ini");
                    ini_write_real("ARCHIPELAGO", "DAMAGE_LINK", global.AP_damagelink);
                    ini_close();
                    obj_archipelago_client.AP_updateTags();
                }

                // OST Shuffle Options
                if (global.submenucoord[30] == 14)
                {
                    global.submenu = 45;
                    global.submenucoord[45] = -2;
                }

                if (global.chapter == 5)
                {
                    // Ralseis (Chapter 5)
                    if (global.submenucoord[30] == 16 && global.tempflag[52] == 1)
                    {
                        global.flag[1392] = !global.flag[1392];
                    }
                }

                // Load the last save
                if (global.submenucoord[30] == 17)
                {
                    if (global.chapter > 2)
                    {
                        with (obj_border_controller)
                        {
                            custom_effect = -1;
                            custom_effect_con = 0;
                            custom_effect_alpha = 0;
                            custom_effect_alpha_target = 0;
                            custom_effect_color = 0;
                            custom_effect_fade_speed = 0.2;
                        }
                    }

                    scr_load();
                }

                // Return to chapter select
                if (global.submenucoord[30] == 18)
                {
                  global.submenu = 34;
                }

                // Return to title
                if (global.submenucoord[30] == 19)
                {
                  global.submenu = 34;
                }

                // Back
                if (global.submenucoord[30] == 20)
                {
                  m_quit = true;
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                global.menuno = 0;
                global.submenu = 0;
            }
        }

        if (global.submenu == 31 || global.submenu == 32 || global.submenu == 33)
        {
            se_select = 0;
            sndbuffer -= 1;
            muschange = 0;
            sndchange = 0;
            audchange = 0;
            
            if (right_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    global.flag[15] = min(global.flag[15] + 0.01, 1);
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    global.flag[16] = min(global.flag[16] + 0.01, 1);
                }
                
                if (global.submenu == 33)
                {
                    global.flag[17] = min(global.flag[17] + 0.01, 1);
                    audchange = 1;
                }
            }
            
            if (left_h())
            {
                if (global.submenu == 31)
                {
                    sndchange = 1;
                    global.flag[15] = max(global.flag[15] - 0.01, 0);
                }
                
                if (global.submenu == 32)
                {
                    muschange = 1;
                    global.flag[16] = max(global.flag[16] - 0.01, 0);
                }
                
                if (global.submenu == 33)
                {
                    audchange = 1;
                    global.flag[17] = max(global.flag[17] - 0.01, 0);
                }
            }
            
            if (sndchange == 1 && sndbuffer < 0)
            {
                audio_group_set_gain(audio_sfx, global.flag[15], 0);
                snd_play(snd_noise);
                sndbuffer = 2;
                ini_open("true_config.ini");
                ini_write_real("AUDIO", "SOUND_VOLUME", global.flag[15]);
                ini_close();
            }
            
            if (muschange == 1)
            {
                if (snd_is_playing(global.AP_music[1]))
                    mus_volume(global.AP_music[1], getmusvol * global.flag[16], 0);
                else if (snd_is_playing(global.currentsong[1]))
                    mus_volume(global.currentsong[1], getmusvol * global.flag[16], 0);
                
                ini_open("true_config.ini");
                ini_write_real("AUDIO", "MUSIC_VOLUME", global.flag[16]);
                ini_close();
            }
            
            if (audchange == 1 && sndbuffer < 0)
            {
                snd_play(snd_noise);
                sndbuffer = 2;
                audio_set_master_gain(0, global.flag[17]);
                ini_open("true_config.ini");
                ini_write_real("AUDIO", "MASTER_VOLUME", global.flag[17]);
                ini_close();
            }
            
            if (button1_p() && onebuffer < 0)
                se_select = 1;
            
            if (button2_p() && twobuffer < 0)
                se_select = 1;
            
            if (se_select == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 34)
        {
            global.submenucoord[34]++;
            
            if (global.submenucoord[34] == 1)
            {
                snd_free_all();
                var lastfade = instance_create(camerax(), cameray(), obj_fadeout);
                lastfade.fadespeed = 0.05;
                lastfade.x = camerax() - 20;
                lastfade.y = cameray() - 20;
                lastfade.image_xscale *= 3;
                lastfade.image_yscale *= 2;
                lastfade.depth = -900000;

                if (global.chapter > 2)
                {
                    with (obj_border_controller)
                        hide_border(0.05);
                }
            }
            
            if (global.submenucoord[34] >= 50)
                if (global.submenucoord[30] == 18)
                  scr_chapterswitch(0);
                else
                  game_restart_true();
        }
/// END

/// REPLACE
            if (controls_quitmenu == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
#if CHAPTER_3 || CHAPTER_5
                ini_open("keyconfig_" + string(global.filechoice) + ".ini");
#else
                ossafe_ini_open("keyconfig_" + string(global.filechoice) + ".ini");
#endif
                
                for (var i = 0; i < 10; i += 1)
                    ini_write_real("KEYBOARD_CONTROLS", string(i), global.input_k[i]);
                
                for (var i = 0; i < 10; i += 1)
                    ini_write_real("GAMEPAD_CONTROLS", string(i), global.input_g[i]);
                
                ini_write_real("SHOULDERLB_REASSIGN", "SHOULDERLB_REASSIGN", obj_gamecontroller.gamepad_shoulderlb_reassign);
#if CHAPTER_1 || CHAPTER_2
                ossafe_ini_close();
                ossafe_savedata_save();
#elsif CHAPTER_4
                ossafe_ini_close();
#else
                ini_close();
#endif
                controls_quitmenu = 0;
                control_select_con = 0;
                global.submenucoord[35] = 0;
                global.submenu = 30;
            }
        }
        
        if (global.is_console && global.submenu == 36)
        {
            if (right_p())
            {
                if (selected_border < (array_length_1d(border_options) - 1))
                {
                    selected_border++;
                    check_border = 1;
                }
            }
            
            if (left_p())
            {
                if (selected_border > 0)
                {
                    selected_border--;
                    check_border = 1;
                }
            }
            
            if (check_border == 1)
            {
                var _border = border_options[selected_border];
                
#if CHAPTER_1
                if (_border == "None" || _border == "なし")
#else
                if (_border == border_options[2])
#endif
                    scr_enable_screen_border(false);
                else
                    scr_enable_screen_border(true);
                
                global.screen_border_id = border_options[selected_border];
#if CHAPTER_3 || CHAPTER_4
                global.tempflag[95] = 1;
                
                with (obj_border_controller)
                    init_border();
                
#endif
                check_border = 0;
            }
            
            if (button1_p() && onebuffer < 0)
                border_select = 1;
            
            if (button2_p() && twobuffer < 0)
                border_select = 1;
            
            if (border_select == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                ossafe_ini_open("keyconfig_" + string(global.filechoice) + ".ini");
                ini_write_string("BORDER", "TYPE", global.screen_border_id);
                ossafe_ini_close();
                ossafe_savedata_save();
                control_select_con = 0;
                global.submenu = 30;
            }
        }
/// CODE
            if (controls_quitmenu == 1)
            {
                selectnoise = 1;
                onebuffer = 2;
                twobuffer = 2;
                ini_open("true_config.ini");
                
                for (var i = 0; i < 10; i += 1)
                    ini_write_real("KEYBOARD_CONTROLS", string(i), global.input_k[i]);
                
                for (var i = 0; i < 10; i += 1)
                    ini_write_real("GAMEPAD_CONTROLS", string(i), global.input_g[i]);
                
                ini_write_real("SHOULDERLB_REASSIGN", "SHOULDERLB_REASSIGN", obj_gamecontroller.gamepad_shoulderlb_reassign);
                ini_close();
                controls_quitmenu = 0;
                control_select_con = 0;
                global.submenucoord[35] = 0;
                global.submenu = 30;
            }
        }
        
        if (global.submenu == 36)
        {
            if (right_p())
            {
                if (selected_border < (array_length_1d(border_options) - 1))
                {
                    selected_border++;
                    check_border = 1;
                }
            }
            
            if (left_p())
            {
                if (selected_border > 0)
                {
                    selected_border--;
                    check_border = 1;
                }
            }
            
            if (check_border == 1)
            {
                var _border = border_options[selected_border];
                
                if (_border == border_options[2])
                    scr_enable_screen_border(false);
                else
                    scr_enable_screen_border(true);
                
                global.screen_border_id = border_options[selected_border];

                if (global.chapter == 3 || global.chapter == 4)
                {
                    global.tempflag[95] = 1;
                    
                    with (obj_border_controller)
                        init_border();
                }

                check_border = 0;
            }
            
            if (button1_p() && onebuffer < 0)
                border_select = 1;
            
            if (button2_p() && twobuffer < 0)
                border_select = 1;

            if (!window_get_fullscreen())
                border_select = 1;
            
            if (border_select == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                ini_open("true_config.ini");
                ini_write_string("BORDER", "TYPE", global.screen_border_id);
                ini_close();
                control_select_con = 0;
                global.submenu = 30;
            }
        }

        if (global.submenu == 45)
        {
            m_quit = 0;
            
            if (sndplay == true)
            {
                if ((button1_p() && onebuffer < 0) || (button2_p() && twobuffer < 0) || (button3_p() && threebuffer < 0) || (up_p() && upbuffer < 0) || (down_p() && downbuffer < 0))
                {
                    threebuffer = 17;
                    sndplay = false;
                    alarm[6] = 15;
                    global.AP_custom_looppoint_preview = false;
                    mus_volume(preview_song[1], 0, 15);
                    snd_resume(global.currentsong[1]);
                    snd_resume(global.AP_music[1]);
                    
                    if (global.AP_music_playing)
                        snd_volume(global.AP_music[1], 1, 15);
                    else
                        snd_volume(global.currentsong[1], 1, 15);
                }
            }
            
            if (global.AP_ost_shuffle)
            {
                if (up_p() && upbuffer < 0)
                {
                    movenoise = true;
                    global.submenucoord[45] -= 1;
                    
                    if (global.submenucoord[45] < -2)
                    {
                        global.submenucoord[45] = done_index;
                        high_index = done_index;
                        low_index = max(high_index - option_count + 1, 0);
                    }
                    else if (global.submenucoord[45] < low_index)
                    {
                        low_index = max(global.submenucoord[45], 0);
                        high_index = min(low_index + option_count - 1, done_index);
                    }
                }
                
                if (down_p() && downbuffer < 0)
                {
                    movenoise = true;
                    global.submenucoord[45] += 1;
                    
                    if (global.submenucoord[45] > done_index)
                    {
                        global.submenucoord[45] = -2;
                        low_index = 0;
                        high_index = min(low_index + option_count - 1, done_index);
                    }
                    else if (global.submenucoord[45] > high_index)
                    {
                        high_index = min(global.submenucoord[45], done_index);
                        low_index = max(high_index - option_count + 1, 0);
                    }
                }
            }
            else
            {
                global.submenucoord[45] = -2;
                low_index = 0;
                high_index = min(low_index + option_count - 1, done_index);
                
                if ((up_p() && upbuffer < 0) || (down_p() && downbuffer < 0))
                    snd_play(snd_cantselect);
            }
            
            if (button1_p() && onebuffer < 0)
            {
                upbuffer = 2;
                downbuffer = 2;
                onebuffer = 2;
                twobuffer = 2;
                selectnoise = 1;
                
                if (global.submenucoord[45] == -2)
                {
                    AP_ost_shuffle_toggle();
                    ini_open(AP_get_save_folder_prefix() + "settings_override.ini");
                    ini_write_real("ARCHIPELAGO", "OST_SHUFFLE", global.AP_ost_shuffle);
                    ini_close();
                }
                
                if (global.submenucoord[45] == -1)
                {
                    global.AP_ost_shuffle_nongerson = !global.AP_ost_shuffle_nongerson;
                    ini_open("true_config.ini");
                    ini_write_real("OST_SHUFFLE", "NONGERSON", global.AP_ost_shuffle_nongerson);
                    ini_close();
                }
                
                for (var i = 0; i < done_index; i++)
                {
                    if (global.submenucoord[45] == i)
                    {
                        global.AP_custom_looppoint_data[i].enabled = !global.AP_custom_looppoint_data[i].enabled;
                        ini_open("true_config.ini");
                        ini_write_real("OST_SHUFFLE", "LOOPPOINT_" + string_upper(string_trim_end(global.AP_custom_looppoint_data[i].songname, [".ogg"])), global.AP_custom_looppoint_data[i].enabled);
                        ini_close();
                    }
                }
                
                if (global.submenucoord[45] == done_index)
                {
                    m_quit = 1;
                    selectnoise = 1;
                }
            }
            
            if (button2_p() && twobuffer < 0)
            {
                m_quit = 1;
                cancelnoise = 1;
            }
            
            if (m_quit == 1)
            {
                onebuffer = 2;
                twobuffer = 2;
                low_index = 0;
                high_index = min(low_index + option_count - 1, done_index);
                global.submenucoord[45] = -2;
                global.submenu = 30;
            }
            
            if (button3_p() && threebuffer < 0)
            {
                for (var i = 0; i < done_index; i++)
                {
                    if (global.submenucoord[45] == i)
                    {
                        upbuffer = 17;
                        downbuffer = 17;
                        onebuffer = 17;
                        twobuffer = 17;
                        threebuffer = 17;
                        alarm[5] = 15;
                        sndplay = true;
                        preview_song[0] = snd_init(global.AP_custom_looppoint_data[i].songname, false);
                        preview_song[1] = mus_loop(preview_song[0]);
                        global.AP_custom_looppoint_preview = true;
                        mus_volume(preview_song[1], 0, 0);
                        mus_volume(preview_song[1], 1, 15);
                        snd_volume(global.currentsong[1], 0, 15);
                        snd_volume(global.AP_music[1], 0, 15);
                        audio_sound_set_track_position(preview_song[1], global.AP_custom_looppoint_data[i].looppoint - 5);
                    }
                }
            }
        }
/// END