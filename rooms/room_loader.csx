#load "all_chapters/all_chapters_rooms.csx"
#load "chapter_select/chapter_select_rooms.csx"
#load "chapter1/chapter1_rooms.csx"
#load "chapter2/chapter2_rooms.csx"
#load "chapter3/chapter3_rooms.csx"
#load "chapter4/chapter4_rooms.csx"
#load "chapter5/chapter5_rooms.csx"

void Build_rooms(int chapter, string scriptPath)
{
  if (chapter > 0) Load_all_chapters_rooms(chapter, scriptPath);

  switch (chapter)
  {
    case 0: Load_chapter_select_rooms(scriptPath); break;
    case 1: Load_chapter1_rooms(scriptPath); break;
    case 2: Load_chapter2_rooms(scriptPath); break;
    case 3: Load_chapter3_rooms(scriptPath); break;
    case 4: Load_chapter4_rooms(scriptPath); break;
    case 5: Load_chapter5_rooms(scriptPath); break;
    default: return;
  }
}

void Build_Early_Rooms(int chapter, string scriptPath)
{
  switch (chapter)
  {
    case 0: Load_Early_Chapter_Select_Rooms(scriptPath); break;

    default: return;
  }
}