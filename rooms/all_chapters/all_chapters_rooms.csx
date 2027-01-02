#load "room_dw_castle_area_1.csx"
#load "room_dw_castle_town.csx"
#load "room_krisroom.csx"
#load "room_gameover.csx"
#load "PLACE_FAILURE.csx"

void Load_all_chapters_rooms(int chapter, string scriptPath)
{
  if (chapter != 1 && chapter != 3)
  {
    Load_room_dw_castle_area_1(chapter);
    Load_room_dw_castle_town(chapter);
  }

  Load_room_krisroom();
  Load_room_gameover();
  Load_PLACE_FAILURE();
}