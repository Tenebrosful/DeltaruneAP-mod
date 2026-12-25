#load "room_krisroom.csx"
#load "room_gameover.csx"
#load "PLACE_FAILURE.csx"

void Load_all_chapters_rooms(string scriptPath)
{
  Load_room_krisroom();
  Load_room_gameover();
  Load_PLACE_FAILURE();
}