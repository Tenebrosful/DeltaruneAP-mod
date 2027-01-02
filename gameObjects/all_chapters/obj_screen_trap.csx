void Add_obj_screen_trap(int chapter)
{
  var obj_screen_trap = Data.GameObjects.ByName("obj_screen_trap");

  var obj_dw_bromide = Data.GameObjects.ByName("obj_dw_bromide");
  obj_dw_bromide.Visible = true;
  obj_dw_bromide.ParentId = obj_screen_trap;

  var obj_dogcheck_trap = Data.GameObjects.ByName("obj_dogcheck_trap");
  obj_dogcheck_trap.ParentId = obj_screen_trap;

  if (chapter == 2)
  {
    var PROCESS_DOG = Data.GameObjects.ByName("PROCESS_DOG");
    PROCESS_DOG.ParentId = obj_dogcheck_trap;

    var obj_dogcheck2 = Data.GameObjects.ByName("obj_dogcheck2");
    obj_dogcheck2.ParentId = obj_dogcheck_trap;
  }
  else
  {
    var dogcheck_object = chapter switch
    {
      1 => Data.GameObjects.ByName("PROCESS_DOG"),
      2 => throw new Exception($"var \"dogcheck_object\" in \"./gameObjects/all_chapters/obj_screen_trap.csx\" is searching for a value for Chapter 2 for some reason."),
      3 => Data.GameObjects.ByName("obj_dogcheck2"),
      4 => Data.GameObjects.ByName("obj_dogcheck2"),
      5 => Data.GameObjects.ByName("obj_dogcheck_ch5"),
      _ => throw new Exception($"var \"dogcheck_object\" in \"./gameObjects/all_chapters/obj_screen_trap.csx\" is missing a value for Chapter {chapter}."),
    };
    dogcheck_object.ParentId = obj_dogcheck_trap;
  }
}