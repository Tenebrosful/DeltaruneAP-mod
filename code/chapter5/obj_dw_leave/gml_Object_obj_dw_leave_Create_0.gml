/// PATCH

/// APPEND
if (variable_global_exists("pre_hospital_room"))
    global.customflags[global.custom_flags_indexes.ch5_hospital_pillar_return_room] = global.pre_hospital_room;

if (global.plot >= 200)
{
    if (global.customflags[global.custom_flags_indexes.ch5_hospital_pillar_return_room] != 0)
        nextroom = global.customflags[global.custom_flags_indexes.ch5_hospital_pillar_return_room];
    else
        nextroom = 122;
}

if (global.plot >= 280)
    nextroom = 150;

if (room == room_dw_garden_hospital || room == room_dw_garden_aquadash)
    nextroom = 53;

/// END