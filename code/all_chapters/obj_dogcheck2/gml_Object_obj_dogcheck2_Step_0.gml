/// IMPORT .ignore if !CHAPTER_2 && !CHAPTER_3 && !CHAPTER_4
if (!trap)
    exit;

if (con == -2)
{
    if (queue_id == 1)
#if CHAPTER_2
        the_dog_is_driving_a_fisher_price_toy_car()
#elsif CHAPTER_3
        the_dog_is_a_fantasy_version_of_itself_in_a_world_so_real_youll_forget_its_not()
#elsif CHAPTER_4
        the_dog_is_just_as_the_ancient_prophecy_foretold_by_time_and_space_has_foretold_across_time_and_space()
#endif
}

if (con < 0)
    exit;

event_inherited();