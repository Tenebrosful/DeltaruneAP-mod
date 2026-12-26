#load "obj_screen_trap.csx"
#load "obj_recruitanim.csx"
#load "obj_egg_counter_text.csx"

void Load_all_chapters_gameobjects(int chapter)
{
  Add_obj_screen_trap(chapter);
  Add_obj_recruitanim();
  Add_obj_egg_counter_text();
}