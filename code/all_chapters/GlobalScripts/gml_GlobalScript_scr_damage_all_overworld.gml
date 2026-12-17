/// PATCH

/// REPLACE
            if (global.hp[global.char[target]] < 1)
/// CODE
            if (global.hp[global.char[target]] < 1 && global.maxhp[global.char[target]] > 0)
/// END

/// AFTER
                global.hp[global.char[target]] -= hpdiff;
/// CODE
                obj_archipelago_client.AP_sendDamagelink(hpdiff)
/// END

#if CHAPTER_5 
/// BEFORE
                        if (ti > 0)
                        {
                            with (obj_climb_susie)
/// CODE
                        if (global.maxhp[1] < 0)
                        {
                            nowriter = true;
                        }
                        else // falling peaches with no kris fix
/// END
#endif