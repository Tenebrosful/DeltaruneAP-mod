void Add_obj_screen_trap(int chapter)
{
  var obj_screen_trap = Data.GameObjects.ByName("obj_screen_trap");

  var obj_dw_bromide = Data.GameObjects.ByName("obj_dw_bromide");
  obj_dw_bromide.Visible = true;
  obj_dw_bromide.ParentId = obj_screen_trap;

  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  obj_dogcheck_trap.ParentId = obj_screen_trap;

  var dogcheck_object = chapter switch
  {
    1 => Data.GameObjects.ByName("PROCESS_DOG"),
    5 => Data.GameObjects.ByName("obj_dogcheck_ch5"),
    6 => throw new Exception($"var \"dogcheck_object\" in \"./gameObjects/all_chapters/obj_screen_trap.csx\" is missing a value for Chapter {chapter}."),
    7 => throw new Exception($"var \"dogcheck_object\" in \"./gameObjects/all_chapters/obj_screen_trap.csx\" is missing a value for Chapter {chapter}."),
    _ => Data.GameObjects.ByName("obj_dogcheck2")
  };
  dogcheck_object.ParentId = obj_dogcheck_trap;
}