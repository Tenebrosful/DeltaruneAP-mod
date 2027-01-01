/// IMPORT
event_inherited();
trackpos = 0;
prev_trackpos = 0;
mus_pos_var = object_get_name(object_index) + "_mus_pos";

if (!variable_global_exists(mus_pos_var))
    variable_global_set(mus_pos_var, 0)
