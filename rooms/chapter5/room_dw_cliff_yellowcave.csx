#load "../room_helper.csx"

void Load_room_dw_cliff_yellowcave()
{
  var room = Data.Rooms.ByName("room_dw_cliff_yellowcave");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 1, 1, 1, 0, "gml_RoomCC_room_dw_cliff_yellowcave_6_PreCreate");
}