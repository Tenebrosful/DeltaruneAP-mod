#load "room_castle_darkdoor.csx"
#load "room_field_start.csx"
#load "room_forest_savepoint2.csx"
#load "room_forest_area5.csx"
#load "room_forest_savepoint3.csx"
#load "room_cc_6f.csx"
#load "room_man.csx"
#load "room_forest_afterthrash2.csx"

void Load_chapter1_rooms(string scriptPath)
{
  Load_room_castle_darkdoor();
  Load_room_field_start();
  Load_room_forest_savepoint2();
  Load_room_forest_area5();
  Load_room_forest_savepoint3();
  Load_room_cc_6f();
  Load_room_man();
  Load_room_forest_afterthrash2();
}