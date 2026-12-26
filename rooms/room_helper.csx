using System.Linq;

void AddSpriteToRoom(UndertaleRoom room, string spriteName, int x, int y, int layerOrder, float scaleX = 1, float scaleY = 1, int imageIndex = 0)
{

  var newSprite = new UndertaleRoom.SpriteInstance()
  {
    Name = UndertaleRoom.SpriteInstance.GenerateRandomName(Data),
    Sprite = Data.Sprites.ByName(spriteName),
    X = x,
    Y = y,
    ScaleX = scaleX,
    ScaleY = scaleY,
    FrameIndex = imageIndex,
  };

  room.Layers[layerOrder].AssetsData.Sprites.Add(newSprite);
}

void AddObjectToRoom(UndertaleRoom room, string objName, int x, int y, int layerOrder, float scaleX = 1, float scaleY = 1, int imageIndex = 0)
{
  var newObject = new UndertaleRoom.GameObject()
  {
    InstanceID = Data.GeneralInfo.LastObj++,
    ObjectDefinition = Data.GameObjects.ByName(objName),
    X = x,
    Y = y,
    ScaleX = scaleX,
    ScaleY = scaleY,
    ImageIndex = imageIndex,
  };
  room.GameObjects.Add(newObject);
  room.Layers[layerOrder].InstancesData.Instances.Add(newObject);
}

void AddObjectToRoomCreationCode(UndertaleRoom room, string objName, int x, int y, int layerOrder, float scaleX = 1, float scaleY = 1, int imageIndex = 0, string creationCode = "")
{
  var newObject = new UndertaleRoom.GameObject()
  {
    InstanceID = Data.GeneralInfo.LastObj++,
    ObjectDefinition = Data.GameObjects.ByName(objName),
    CreationCode = Data.Code.ByName(creationCode),
    X = x,
    Y = y,
    ScaleX = scaleX,
    ScaleY = scaleY,
    ImageIndex = imageIndex,
  };
  room.GameObjects.Add(newObject);
  room.Layers[layerOrder].InstancesData.Instances.Add(newObject);
}

void AddObjectToRoomPrecreate(UndertaleRoom room, string objName, int x, int y, int layerOrder, float scaleX = 1, float scaleY = 1, int imageIndex = 0, string precreateCode = "")
{
  var newObject = new UndertaleRoom.GameObject()
  {
    InstanceID = Data.GeneralInfo.LastObj++,
    ObjectDefinition = Data.GameObjects.ByName(objName),
    PreCreateCode = Data.Code.ByName(precreateCode),
    X = x,
    Y = y,
    ScaleX = scaleX,
    ScaleY = scaleY,
    ImageIndex = imageIndex,
  };
  room.GameObjects.Add(newObject);
  room.Layers[layerOrder].InstancesData.Instances.Add(newObject);
}

void RemoveObjectFromRoom(UndertaleRoom room, uint instanceID, int layerOrder)
{
  var objectInstance = room.GameObjects.ByInstanceID(instanceID);
  room.GameObjects.Remove(objectInstance);
  room.Layers[layerOrder].InstancesData.Instances.Remove(objectInstance);
}

void AddTileToRoom(UndertaleRoom room, UndertaleBackground bg, int x, int y, int layerOrder, int sourceX, int sourceY, uint width, uint height, int tiledepth = 999999)
{
  var tile = new UndertaleRoom.Tile()
  {
    InstanceID = Data.GeneralInfo.LastTile++,
    BackgroundDefinition = bg,
    X = x,
    Y = y,
    SourceX = sourceX,
    SourceY = sourceY,
    Width = width,
    Height = height,
    TileDepth = tiledepth
  };

  room.Tiles.Add(tile);
  room.Layers[layerOrder].TilesData.TileData[x / width][y / height] = tile.InstanceID;
}

void ChangeTile(UndertaleRoom room, int x, int y, int layerOrder, uint id)
{
  room.Layers[layerOrder].TilesData.TileData[y][x] = id;
}

UndertaleRoom CreateRoom(string name, uint width, uint height, UndertaleRoom.RoomEntryFlags flags)
{
  var room = new UndertaleRoom()
  {
    Name = Data.Strings.MakeString(name),
    Caption = null,
    Width = width,
    Height = height,
    Flags = flags,
  };

  Data.Rooms.Add(room);
  Data.GeneralInfo.RoomOrder.Add(new UndertaleResourceById<UndertaleRoom, UndertaleChunkROOM>() { Resource = room });

  return room;
}

UndertaleRoom.Layer CreateLayer(UndertaleRoom room, string layerName, UndertaleRoom.LayerType layerType = UndertaleRoom.LayerType.Instances, int layerDepth = 0)
{
  uint layerId = 0;

  foreach (UndertaleRoom _room in Data.Rooms)
  {
    if (_room is null)
      continue;
    foreach (UndertaleRoom.Layer _layer in _room.Layers)
    {
      if (_layer.LayerId >= layerId)
        layerId = _layer.LayerId + 1;
    }
  }

  if (layerType == UndertaleRoom.LayerType.Assets)
  {
    var layer = new UndertaleRoom.Layer()
    {
      LayerName = Data.Strings.MakeString(layerName),
      LayerId = layerId,
      Data = new UndertaleRoom.Layer.LayerAssetsData(),
      LayerType = layerType,
      LayerDepth = layerDepth,
    };

    layer.AssetsData.Sprites ??= new UndertalePointerList<UndertaleRoom.SpriteInstance>();
    layer.AssetsData.LegacyTiles ??= new UndertalePointerList<UndertaleRoom.Tile>();
    layer.AssetsData.Sequences ??= new UndertalePointerList<UndertaleRoom.SequenceInstance>();

    room.Layers.Add(layer);

    return layer;
  }
  else if (layerType == UndertaleRoom.LayerType.Background)
  {
    var layer = new UndertaleRoom.Layer()
    {
      LayerName = Data.Strings.MakeString(layerName),
      LayerId = layerId,
      Data = new UndertaleRoom.Layer.LayerBackgroundData(),
      LayerType = layerType,
      LayerDepth = layerDepth,
    };

    room.Layers.Add(layer);

    return layer;
  }
  else
  {
    var layer = new UndertaleRoom.Layer()
    {
      LayerName = Data.Strings.MakeString(layerName),
      LayerId = layerId,
      Data = new UndertaleRoom.Layer.LayerInstancesData(),
      LayerType = layerType,
      LayerDepth = layerDepth,
    };

    room.Layers.Add(layer);

    return layer;
  }
}

void TileDataImport(UndertaleRoom room, string path, int layerOrder)
{
  uint[][] tileDataNew = (uint[][])room.Layers[layerOrder].TilesData.TileData.Clone();
  string[] tileDataLines = null;
  tileDataLines = File.ReadAllLines(path);

  char delimChar = ';';
  Func<string, uint> numParseFunc = (x) => UInt32.Parse(x);

  for (int i = 0; i < tileDataLines.Length; i++)
  {
    uint[] dataRow;
    dataRow = tileDataLines[i].Split(delimChar).Select(numParseFunc).ToArray();

    tileDataNew[i] = dataRow;
  }

  room.Layers[layerOrder].TilesData.TileData = tileDataNew;
}