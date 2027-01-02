#load "../room_helper.csx"

void Load_room_dw_castle_town(int chapter)
{
  string roomName = chapter == 2 ? "room_dw_castle_area_2_transformed" : "room_dw_castle_town";
  string precreateCode = chapter switch
  {
    2 => "gml_RoomCC_room_dw_castle_area_2_transformed_0_PreCreate",
    4 => "gml_RoomCC_room_dw_castle_town_13_PreCreate",
    5 => "gml_RoomCC_room_dw_castle_town_7_PreCreate",
    _ => throw new Exception($"string \"precreateCode\" in \"./rooms/all_chapters/room_dw_castle_town.csx\" is missing values for Chapter {chapter}.")
  };
  uint doorX = chapter switch
  {
    2 => 101280,
    4 => 101573,
    5 => 101460,
    _ => throw new Exception($"uint \"doorX\" in \"./rooms/all_chapters/room_dw_castle_town.csx\" is missing values for Chapter {chapter}.")
  };

  var room = Data.Rooms.ByName(roomName);
  RemoveObjectFromRoom(room, doorX, 1);
  AddObjectToRoomPrecreate(room, "obj_doorAny", 720, 1587, 1, 2, 1, 0, precreateCode);
}