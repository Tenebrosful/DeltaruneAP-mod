void Add_obj_dogcheck_trap()
{
  var obj_screen_trap = Data.GameObjects.ByName("obj_screen_trap");
  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  obj_dogcheck_trap.ParentId = obj_screen_trap;
}