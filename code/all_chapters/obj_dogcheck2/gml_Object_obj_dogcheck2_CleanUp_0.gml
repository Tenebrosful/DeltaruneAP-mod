/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_4
event_inherited();

#if CHAPTER_2
if (i_ex(blackall))
    instance_destroy(blackall);

if (i_ex(obj_marker))
{
    with (obj_marker)
    {
        if (sprite_index == spr_dogcar)
            instance_destroy();
    }
}
#elsif CHAPTER_4
if (i_ex(_prophecy))
{
    with (_prophecy)
    {
        instance_destroy(prophecy_icon);
        instance_destroy(prophecy_text);
        instance_destroy();
    }
}
#endif