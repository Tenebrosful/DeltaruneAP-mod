void Add_obj_dw_bromide()
{
  var obj_screen_trap = Data.GameObjects.ByName("obj_screen_trap");
  var obj_dw_bromide = Data.GameObjects.ByName("obj_dw_bromide");
  obj_dw_bromide.Visible = true;
  obj_dw_bromide.ParentId = obj_screen_trap;
}