#load "../room_helper.csx"

void Load_room_dw_cliff_netskieclimb()
{
  var room = Data.Rooms.ByName("room_dw_cliff_netskieclimb");

  AddObjectToRoomPrecreate(room, "obj_musicer_room", 0, 0, 5, 1, 1, 0, "gml_RoomCC_room_dw_cliff_netskieclimb_159_PreCreate");
}