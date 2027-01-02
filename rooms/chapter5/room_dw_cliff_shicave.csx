#load "../room_helper.csx"

void Load_room_dw_cliff_shicave()
{
  var room = Data.Rooms.ByName("room_dw_cliff_shicave");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 2, 1, 1, 0, "gml_RoomCC_room_dw_cliff_shicave_19_PreCreate");
}