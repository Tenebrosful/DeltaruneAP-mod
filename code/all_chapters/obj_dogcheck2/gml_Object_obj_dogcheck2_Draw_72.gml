/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
event_inherited();

#if !CHAPTER_3
if (!trap || con < 0)
    exit;

var _xdiff = prev_camerax - camerax();
var _ydiff = prev_cameray - cameray();

#if CHAPTER_2
with (blackall)
{
    x -= _xdiff;
    y -= _ydiff;
    depth = -1000;
}

if (i_ex(obj_marker))
{
    with (obj_marker)
    {
        if (sprite_index == spr_dogcar)
        {
            x -= _xdiff;
            y -= _ydiff;
            depth = -1000 - (y - cameray());
        }
    }
}
#elsif CHAPTER_4
with (_prophecy)
{
    x -= _xdiff;
    y -= _ydiff;
    prophecy_icon.x -= _xdiff;
    prophecy_icon.y -= _ydiff;
    prophecy_text.x -= _xdiff;
    prophecy_text.y -= _ydiff;
}
#endif

prev_camerax = camerax();
prev_cameray = cameray();
#endif