void Add_obj_dogcheck2()
{
  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  var obj_dogcheck2 = Data.GameObjects.ByName("obj_dogcheck2");
  obj_dogcheck2.ParentId = obj_dogcheck_trap;
}