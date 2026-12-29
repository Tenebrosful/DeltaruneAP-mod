/// IMPORT
if (trap)
{
    if (con == -2)
    {
        if (queue_id == 1)
            the_dog_is_asleep();
    }
    
    if (con < 0)
        exit;
    
    if (con == 12)
        scr_windowcaption("DELTARUNE");
    
    event_inherited();
}
else
{
    if (keyboard_check(vk_backspace) && keyboard_check_pressed(ord("R")))
        game_restart_true();
}