#load "../room_helper.csx"

void Load_room_dw_cliff_silver_hammer()
{
  var room = Data.Rooms.ByName("room_dw_cliff_silver_hammer");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 3, 1, 1, 0, "gml_RoomCC_room_dw_cliff_silver_hammer_2_PreCreate");
}