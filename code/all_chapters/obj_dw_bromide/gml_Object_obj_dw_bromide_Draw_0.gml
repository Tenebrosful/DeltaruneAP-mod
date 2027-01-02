/// IMPORT
if (con < 0 || _bromide_sprite == -4)
    exit;

draw_sprite_ext(_bromide_sprite, 0, camerax(), cameray() + _bromide_y, 1 / trapdarkmultiplier, 1 / trapdarkmultiplier, 0, c_white, 1);

if (_bromide_sprite == 6188 && global.lang == "ja")
    draw_sprite(spr_bromide_r_tag, 0, camerax() + 263, cameray() + _bromide_y + 791);
