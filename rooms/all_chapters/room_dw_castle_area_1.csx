#load "../room_helper.csx"

void Load_room_dw_castle_area_1(int chapter)
{
  uint markerX = chapter switch
  {
    2 => 101181,
    4 => 101539,
    5 => 101426,
    _ => throw new Exception($"uint \"markerX\" in \"./rooms/all_chapters/room_dw_castle_area_1.csx\" is missing values for Chapter {chapter}.")
  };

  var room = Data.Rooms.ByName("room_dw_castle_area_1");
  room.GameObjects.ByInstanceID(markerX).Y = 150;
}