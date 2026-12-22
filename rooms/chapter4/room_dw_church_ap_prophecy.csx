#load "../room_helper.csx"

void Load_room_dw_church_ap_prophecy()
{
  var room = new UndertaleRoom()
  {
    Name = Data.Strings.MakeString("room_dw_church_ap_prophecy"),
    Caption = null,
    Width = 1000,
    Height = 720
  };

  AddObjectToRoom(room, "obj_musicer_dw_church", 0, 0, 0, 1, 1);
}