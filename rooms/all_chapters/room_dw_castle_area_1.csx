#load "../room_helper.csx"

void Load_room_dw_castle_area_1(int chapter)
{
  uint markerX = chapter switch
  {
    2 => 101181,
    4 => 101539,
    5 => 101426,
    _ => ScriptError($"uint \"markerX\" in \"./rooms/all_chapters/room_dw_castle_area_1.csx\" is missing a value for the current chapter.")
  };

  var room = Data.Rooms.ByName("room_dw_castle_area_1");
  room.GameObjects.ByInstanceID(markerX).Y = 150;
}