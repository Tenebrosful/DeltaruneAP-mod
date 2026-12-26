#load "../room_helper.csx"

void Load_PLACE_ARCHIPELAGO_CONNECT()
{
  var room = Data.Rooms.ByName("PLACE_ARCHIPELAGO_CONNECT");

  CreateLayer(room, "UI", UndertaleRoom.LayerType.Instances, -100);
  CreateLayer(room, "Instances", UndertaleRoom.LayerType.Instances, 0);
  CreateLayer(room, "Background", UndertaleRoom.LayerType.Background, 2147483600);

  AddObjectToRoom(room, "obj_archipelago_connect_ui", 0, 0, 0, 1, 1);
}

void Create_GameObjects_PLACE_ARCHIPELAGO_CONNECT()
{
  var flags = UndertaleRoom.RoomEntryFlags.IsGMS2_3 | UndertaleRoom.RoomEntryFlags.IsGMS2;

  var room = CreateRoom("PLACE_ARCHIPELAGO_CONNECT", 640, 480, flags);
}