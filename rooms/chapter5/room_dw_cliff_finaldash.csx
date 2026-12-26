#load "../room_helper.csx"

void Load_room_dw_cliff_finaldash()
{
  var room = Data.Rooms.ByName("room_dw_cliff_finaldash");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 6, 1, 1, 0, "gml_RoomCC_room_dw_cliff_finaldash_69_PreCreate");
}