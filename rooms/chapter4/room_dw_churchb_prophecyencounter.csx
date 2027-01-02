#load "../room_helper.csx"

void Load_room_dw_churchb_prophecyencounter()
{
  var room = Data.Rooms.ByName("room_dw_churchb_prophecyencounter");

  AddObjectToRoom(room, "obj_musicer_dw_church2", 0, 0, 2, 1, 1);
}