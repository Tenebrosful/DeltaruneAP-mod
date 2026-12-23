void Add_obj_dogcheck_ch5()
{
  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  var obj_dogcheck_ch5 = Data.GameObjects.ByName("obj_dogcheck_ch5");
  obj_dogcheck_ch5.ParentId = obj_dogcheck_trap;
}