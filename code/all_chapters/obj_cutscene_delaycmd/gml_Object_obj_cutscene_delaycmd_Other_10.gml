/// PATCH .ignore if !CHAPTER_2 && !CHAPTER_3

/// REPLACE
if (i_ex(command_actor[0]))
/// CODE
if (i_ex(command_actor[0]) || _c == "customfunc")
/// END