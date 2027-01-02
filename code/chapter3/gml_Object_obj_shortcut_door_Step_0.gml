/// PATCH

/// AFTER
            global.entrance = 23;
/// CODE
            if (door_location == 100)
            {
                with (obj_border_controller)
                {
                    set_border(scr_get_border(other.door_destination), 1);
                    show_border();
                }
            }
/// END