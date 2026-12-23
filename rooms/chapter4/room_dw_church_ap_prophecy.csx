#load "../room_helper.csx"

void Load_room_dw_church_ap_prophecy()
{
  var room = Data.Rooms.ByName("room_dw_church_tallbookcases_backup");
  room.Name = Data.Strings.MakeString("room_dw_church_ap_prophecy");
  room.GridWidth = 40;
  room.GridHeight = 40;
  room.Width = 1000;
  room.Height = 720;

  room.GameObjects.ByInstanceID(106912).X = 20;
  room.GameObjects.ByInstanceID(106912).Y = 500;
  AddObjectToRoomCreationCode(room, "obj_darkness_overlay", 0, 40, 0, 1, 1, 0, "gml_RoomCC_room_dw_church_pianopiece_right_61_Create");
  AddObjectToRoomPrecreate(room, "obj_trigger", 280, 520, 0, 44, 8, 0, "gml_RoomCC_room_dw_church_ap_2_PreCreate");
  AddObjectToRoom(room, "obj_dw_church_ap", 342, 261, 0, 2, 2, 0);

  for (uint remove = 106957; remove >= 106914; remove--)
  {
    RemoveObjectFromRoom(room, remove, 1);
  }

  AddObjectToRoomPrecreate(room, "obj_doorAny", -30, 520, 1, 1, 2, 0, "gml_RoomCC_room_dw_church_ap_0_PreCreate");
  AddObjectToRoom(room, "obj_markerAny", 20, 500, 1, 1, 1, 14);
  AddObjectToRoom(room, "obj_solidblockDark", 0, 600, 1, 25, 1, 0);
  AddObjectToRoom(room, "obj_solidblockDark", 0, 480, 1, 25, 1, 0);
  AddObjectToRoomPrecreate(room, "obj_doorAny", 990, 520, 1, 1, 2, 0, "gml_RoomCC_room_dw_church_ap_1_PreCreate");
  AddObjectToRoom(room, "obj_markerAny", 940, 500, 1, 1, 1, 15);
  

  CreateLayer(room, "CUTSCENE_MARKERS", UndertaleRoom.LayerType.Instances, -200);
  AddObjectToRoomPrecreate(room, "obj_genmarker", 350, 320, 5, 300, 180, 0, "gml_RoomCC_room_dw_church_ap_3_PreCreate");

  CreateLayer(room, "WINDOWS", UndertaleRoom.LayerType.Instances, 100);
  AddObjectToRoomPrecreate(room, "obj_light_window_mask", 40, 40, 6, 2, 2, 0, "gml_RoomCC_room_dw_church_pianopiece_right_62_PreCreate");
  AddObjectToRoomPrecreate(room, "obj_light_window_mask", 800, 40, 6, 2, 2, 0, "gml_RoomCC_room_dw_church_pianopiece_right_62_PreCreate");
  
  var LEGEND_MARKERS = CreateLayer(room, "LEGEND_MARKERS", UndertaleRoom.LayerType.Assets, 900000);
  LEGEND_MARKERS.IsVisible = false;
  AddSpriteToRoom(room, "spr_pxwhite", 0, 240, 7, 280, 280, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 720, 240, 7, 280, 280, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 0, 600, 7, 1000, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 240, 640, 7, 520, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 0, 640, 7, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 120, 640, 7, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 960, 640, 7, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 840, 640, 7, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 240, 680, 7, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 720, 680, 7, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 560, 680, 7, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 400, 680, 7, 40, 40, 0);

  room.Layers[2].TilesData.Background = Data.Backgrounds.ByName("bg_dw_library_tileset_new");
  room.Layers[2].TilesData.TilesX = 25;
  room.Layers[2].TilesData.TilesY = 18;
  TileDataImport(room, """C:\Users\emers\Documents\DeltaruneAP-mod\rooms\chapter4\room_dw_church_ap_prophecy_tiles\Tiles_new_foreground_tiledata.csv""", 2);
  room.Layers[2].TilesData.TileDataUpdated();

  room.Layers[3].TilesData.Background = Data.Backgrounds.ByName("bg_dw_library_tileset_new");
  room.Layers[3].TilesData.TilesX = 25;
  room.Layers[3].TilesData.TilesY = 18;
  TileDataImport(room, """C:\Users\emers\Documents\DeltaruneAP-mod\rooms\chapter4\room_dw_church_ap_prophecy_tiles\Tiles_new_main_tiledata.csv""", 3);
  room.Layers[3].TilesData.TileDataUpdated();
}