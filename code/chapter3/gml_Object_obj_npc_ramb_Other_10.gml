/// PATCH

/// REPLACE
        var rank_rewards = [];
        rank_rewards[0][0] = 5;
        rank_rewards[0][1] = "armor";
        rank_rewards[0][2] = 3;
        rank_rewards[1][0] = 4;
        rank_rewards[1][1] = "armor";
        rank_rewards[1][2] = 3;
        rank_rewards[2][0] = 3;
        rank_rewards[2][1] = "item";
        rank_rewards[2][2] = 2;
        rank_rewards[3][0] = 2;
        rank_rewards[3][1] = "item";
        rank_rewards[3][2] = 2;
        rank_rewards[4][0] = 1;
        rank_rewards[4][1] = "item";
        rank_rewards[4][2] = 34;
        
        if (global.plot >= 160)
        {
            board_flag = 1174;
            rank_rewards[0][0] = 5;
            rank_rewards[0][1] = "armor";
            rank_rewards[0][2] = 4;
            rank_rewards[1][0] = 4;
            rank_rewards[1][1] = "armor";
            rank_rewards[1][2] = 4;
            rank_rewards[2][0] = 3;
            rank_rewards[2][1] = "item";
            rank_rewards[2][2] = 28;
            rank_rewards[3][0] = 2;
            rank_rewards[3][1] = "item";
            rank_rewards[3][2] = 28;
            rank_rewards[4][0] = 1;
            rank_rewards[4][1] = "armor";
            rank_rewards[4][2] = 24;
        }
        
        var rank_index = scr_flag_get(board_flag);
        var rank_letter = scr_get_rank_letter(board_flag);
        var z_rank = scr_flag_get(board_flag) == 0;
        
        if (!z_rank)
        {
            var rank_reward_item = "";
            var rank_reward_category = "";
            
            for (var i = 0; i < array_length(rank_rewards); i++)
            {
                if (rank_rewards[i][0] == rank_index)
                {
                    rank_reward_item = rank_rewards[i][2];
                    rank_reward_category = rank_rewards[i][1];
                    break;
                }
            }
            
            var get_item_text = scr_itemget_anytype_text(rank_reward_item, rank_reward_category);
            var sentence_end = noroom ? "/" : "/%";
            scr_speaker("no_name");
            msgsetsubloc(0, "\\M1* Kris^1! Bang-up job getting ~1-rank^1, luv^1! For that^1, a little prize...~2", rank_letter, sentence_end, "obj_npc_ramb_slash_Other_10_gml_78_0");
            
            if (noroom)
            {
                var item_type = (rank_reward_category == "armor") ? stringsetloc("ARMORs", "obj_npc_ramb_slash_Other_10_gml_82_0_b") : stringsetloc("ITEMs", "obj_npc_ramb_slash_Other_10_gml_82_1");
                msgnextsubloc("\\M3* Ah^1, you're holding too many \\cY~1\\cW^1, luv. Get rid of something?/%", item_type, "obj_npc_ramb_slash_Other_10_gml_83_0");
            }
            else
            {
                get_prize(get_item_text);
            }
        }
/// CODE
        if (global.plot >= 160)
            board_flag = 1174;
        
        var rank_letter = scr_get_rank_letter(board_flag);
        var z_rank = scr_flag_get(board_flag) == 0;
        
        if (!z_rank)
        {
            scr_speaker("no_name");
            msgsetsub(0, "\\M1* Kris^1! Bang-up job getting ~1-rank^1, luv^1! For that^1, a little prize.../%", rank_letter);
            get_prize_sequence = true;
        }
/// END

/// AFTER
                scr_speaker("no_name");
                msgsetloc(0, "\\M1* Kris^1, games are supposed to be fun. Don't let it feel like a job^1, alright?/%", "obj_npc_ramb_slash_Other_10_gml_17_0");
/// CODE
                
                if (global.plot >= 250)
                {
                    scr_speaker("no_name");
                    msgsetloc(0, "\\M1* Kris^1, luv^1! Managed to escape Tenna^1, eh?/", "obj_npc_ramb_slash_Other_10_gml_204_0");
                    msgnextloc("\\M4* Best not stay here long then^1, I'm afraid./", "obj_npc_ramb_slash_Other_10_gml_71_0");
                    msgnextloc("* Never know when he'll poke his nose around.../%", "obj_npc_ramb_slash_Other_10_gml_71_0");
                }
/// END

/// REPLACE
    else if (global.plot < 205)
/// CODE
    else if (global.plot < 280)
/// END

/// REPLACE
        if (global.plot >= 150 && global.plot < 230)
/// CODE
        if (global.plot >= 150 && global.plot < 280)
/// END

/// REPLACE
                var sentence_end = prev_s_rank ? "/%" : "/";
/// CODE
                var sentence_end = prev_s_rank ? "/%" : "/%";
/// END

/// REPLACE
                msgnextsubloc("\\M7* Blast it. Maybe you missed something from the first stage...?~1", sentence_end, "obj_npc_ramb_slash_Other_10_gml_202_0");
                
                if (!prev_s_rank)
                    msgnextloc("\\M0* If only you'd gotten S-Rank earlier.../%", "obj_npc_ramb_slash_Other_10_gml_206_0");
/// CODE
                msgnextsubloc("\\M7* Blast it. Maybe what you're looking for is somewhere else...?~1", sentence_end, "obj_npc_ramb_slash_Other_10_gml_202_0");
/// END