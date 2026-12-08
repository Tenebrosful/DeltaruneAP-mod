#load "../room_helper.csx"

void Load_room_dw_church_lantern_hallway()
{
  var room = Data.Rooms.ByName("room_dw_church_lantern_hallway");

  AddObjectToRoom(room, "obj_musicer_dw_church", 0, 0, 3, 1, 1);
}