#load "common/common_gameobjects.csx"
#load "all_chapters/all_chapters_gameobjects.csx"
#load "chapter_select/chapter_select_gameobjects.csx"
#load "chapter1/chapter1_gameobjects.csx"
#load "chapter2/chapter2_gameobjects.csx"
#load "chapter3/chapter3_gameobjects.csx"
#load "chapter4/chapter4_gameobjects.csx"
#load "chapter5/chapter5_gameobjects.csx"

void Build_gameobjects(int chapter)
{
  Load_common_gameobjects();

  if (chapter > 0) Load_all_chapters_gameobjects();

  switch (chapter)
  {
    case 0: Load_chapter_select_gameobjects(); break;
    case 1: Load_chapter1_gameobjects(); break;
    case 2: Load_chapter2_gameobjects(); break;
    case 3: Load_chapter3_gameobjects(); break;
    case 4: Load_chapter4_gameobjects(); break;
    case 5: Load_chapter5_gameobjects(); break;
    default: return;
  }
}