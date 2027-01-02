/// PATCH

/// PREPEND
global.screen_border_id = "None";
/// END

/// AFTER
kris.rhythmer = id;
/// CODE
with (instance_create(0, 0, obj_object))
{
    editor = other;
    depth = editor.depth - 20;
    
    draw_func = function()
    {
        if (editor.song_initialized && editor.mousefade > 0)
            draw_sprite(spr_rhythmgame_editor_mouse, 0, mouse_x, mouse_y);
    };
}
/// END

/// BEFORE
savecon = 0;
/// CODE
low_index = 0;
high_index = min(low_index + 9, array_length(tracklist) - 1);
/// END