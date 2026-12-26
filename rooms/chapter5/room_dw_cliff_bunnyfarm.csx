#load "../room_helper.csx"

void Load_room_dw_cliff_bunnyfarm()
{
  var room = Data.Rooms.ByName("room_dw_cliff_bunnyfarm");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 6, 1, 1, 0, "gml_RoomCC_room_dw_cliff_bunnyfarm_57_PreCreate");
}