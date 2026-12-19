/// IMPORT
if (!init)
{
    init = true;
    sprite_index = spr_dw_church_prophecy_initial1;
    var tempname = asset_get_index("spr_dw_church_prophecy_" + extflag);
    
    if (sprite_exists(tempname))
        sprite_index = tempname;
    
    scr_darksize();
    var _icon = asset_get_index("spr_dw_church_prophecy_" + extflag + "_icon");
    
    if (sprite_exists(_icon))
        prophecy_icon.initialize_sprite(_icon);
}

siner++;
