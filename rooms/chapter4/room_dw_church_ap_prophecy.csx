#load "../room_helper.csx"

void Load_room_dw_church_ap_prophecy(string scriptPath)
{
  var room = Data.Rooms.ByName("room_dw_church_tallbookcases_backup"); // keep referring to the room with this name in the code, that way it will correctly compile into an UndertaleRoom reference to room_dw_church_ap_prophecy
  room.Name = Data.Strings.MakeString("room_dw_church_ap_prophecy");   // do not refer to it with this name or the game will compile thinking room_dw_church_ap_prophecy is an instance variable, causing an undefined variable crash
  room.GridWidth = 40;
  room.GridHeight = 40;
  room.Width = 1000;
  room.Height = 720;

  CreateLayer(room, "CUTSCENE_MARKERS", UndertaleRoom.LayerType.Instances, -200);
  CreateLayer(room, "WINDOWS", UndertaleRoom.LayerType.Instances, 200);
  var LEGEND_MARKERS = CreateLayer(room, "LEGEND_MARKERS", UndertaleRoom.LayerType.Assets, 900000);
  LEGEND_MARKERS.IsVisible = false;

  room.RearrangeLayers();

  AddObjectToRoomPrecreate(room, "obj_genmarker", 350, 320, 0, 300, 180, 0, "gml_RoomCC_room_dw_church_ap_prophecy_0_PreCreate");

  room.GameObjects.ByInstanceID(106912).X = 20;
  room.GameObjects.ByInstanceID(106912).Y = 500;
  AddObjectToRoomCreationCode(room, "obj_darkness_overlay", 0, 40, 1, 1, 1, 0, "gml_RoomCC_room_dw_church_ap_prophecy_1_Create");
  AddObjectToRoomPrecreate(room, "obj_trigger", 280, 520, 1, 44, 8, 0, "gml_RoomCC_room_dw_church_ap_prophecy_2_PreCreate");
  AddObjectToRoom(room, "obj_dw_church_ap_prophecy", 342, 261, 1, 2, 2, 0);
  AddObjectToRoom(room, "obj_musicer_dw_church", 0, 0, 1, 1, 1, 0);

  for (uint remove = 106957; remove >= 106914; remove--)
  {
    RemoveObjectFromRoom(room, remove, 2);
  }

  AddObjectToRoomPrecreate(room, "obj_doorAny", -30, 520, 2, 1, 2, 0, "gml_RoomCC_room_dw_church_ap_prophecy_3_PreCreate");
  AddObjectToRoom(room, "obj_markerAny", 20, 500, 2, 1, 1, 14);
  AddObjectToRoom(room, "obj_solidblockDark", 0, 600, 2, 25, 1, 0);
  AddObjectToRoom(room, "obj_solidblockDark", 0, 480, 2, 25, 1, 0);
  AddObjectToRoomPrecreate(room, "obj_doorAny", 990, 520, 2, 1, 2, 0, "gml_RoomCC_room_dw_church_ap_prophecy_4_PreCreate");
  AddObjectToRoom(room, "obj_markerAny", 940, 500, 2, 1, 1, 15);

  AddObjectToRoomPrecreate(room, "obj_light_window_mask", 40, 40, 3, 2, 2, 0, "gml_RoomCC_room_dw_church_ap_prophecy_5_PreCreate");
  AddObjectToRoomPrecreate(room, "obj_light_window_mask", 800, 40, 3, 2, 2, 0, "gml_RoomCC_room_dw_church_ap_prophecy_6_PreCreate");

  AddSpriteToRoom(room, "spr_pxwhite", 0, 240, 4, 280, 280, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 720, 240, 4, 280, 280, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 0, 600, 4, 1000, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 240, 640, 4, 520, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 0, 640, 4, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 120, 640, 4, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 960, 640, 4, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 840, 640, 4, 40, 80, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 240, 680, 4, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 720, 680, 4, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 560, 680, 4, 40, 40, 0);
  AddSpriteToRoom(room, "spr_pxwhite", 400, 680, 4, 40, 40, 0);

  room.Layers[5].TilesData.Background = Data.Backgrounds.ByName("bg_dw_library_tileset_new");
  room.Layers[5].TilesData.TilesX = 25;
  room.Layers[5].TilesData.TilesY = 18;
  TileDataImport(room, Path.Combine(scriptPath, """rooms\chapter4\room_dw_church_ap_prophecy_tiles\Tiles_new_foreground_tiledata.csv"""), 5);
  room.Layers[5].TilesData.TileDataUpdated();

  room.Layers[6].TilesData.Background = Data.Backgrounds.ByName("bg_dw_library_tileset_new");
  room.Layers[6].TilesData.TilesX = 25;
  room.Layers[6].TilesData.TilesY = 18;
  TileDataImport(room, Path.Combine(scriptPath, """rooms\chapter4\room_dw_church_ap_prophecy_tiles\Tiles_new_main_tiledata.csv"""), 6);
  room.Layers[6].TilesData.TileDataUpdated();
}