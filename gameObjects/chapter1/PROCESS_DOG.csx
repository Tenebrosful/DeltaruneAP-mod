void Add_PROCESS_DOG()
{
  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  var PROCESS_DOG = Data.GameObjects.ByName("PROCESS_DOG");
  PROCESS_DOG.ParentId = obj_dogcheck_trap;
}