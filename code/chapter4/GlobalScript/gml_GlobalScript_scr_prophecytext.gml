/// PATCH

/// BEFORE
        default:
/// CODE
        case "ap":
            textstring[0] = stringsetloc("TO EACH ISLAND THE ANGELS DESCEND.#THEIR ONLY GOAL: TO SEE THE END.", "scr_prophecytext_slash_scr_prophecytext_gml_137_0");
            
            if (room != room_dw_church_tallbookcases_backup)
                textstring[0] = ap_prophecy_text;
            
            break;
        
/// END

/// AFTER
            textstring[0] = stringsetloc("A WORLD BASKED IN PUREST LIGHT.#BENEATH IT, GREW ETERNAL NIGHT.", "scr_prophecytext_slash_scr_prophecytext_gml_26_0");
/// CODE
            if (ap_prophecy_text != "default" && room != room_dw_church_intro_guei && room != room_dw_churchc_titanclimb2_post)
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER     
            textstring[0] = stringsetloc("THEY'LL HEAR THE RING OF HEAVEN'S CALL.", "scr_prophecytext_slash_scr_prophecytext_gml_63_0");
/// CODE
            if (ap_prophecy_text != "default")
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER     
            textstring[0] = stringsetloc("THEY'LL SEE THE TAIL OF HELL TAKE CRAWL.", "scr_prophecytext_slash_scr_prophecytext_gml_66_0");
/// CODE
            if (ap_prophecy_text != "default")
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER
            textstring[0] = stringsetloc("IF FOUNTAINS FREED, THE ROARING CRIES.#AND TITANS SHAPE FROM DARKENED EYES.", "scr_prophecytext_slash_scr_prophecytext_gml_29_0");
/// CODE
            if (ap_prophecy_text != "default" && room != room_dw_church_intro_guei && room != room_dw_churchc_titanclimb2_post)
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER
            textstring[0] = stringsetloc("THE LIGHT AND DARK, BOTH BURNING DIRE.#A COUNTDOWN TO THE EARTH'S EXPIRE.", "scr_prophecytext_slash_scr_prophecytext_gml_32_0");
/// CODE
            if (ap_prophecy_text != "default" && room != room_dw_church_shadowgerson && room != room_dw_churchc_titanclimb2_post)
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER
            textstring[0] = stringsetloc("THE QUEEN'S CHARIOT#CANNOT BE STOPPED.", "scr_prophecytext_slash_scr_prophecytext_gml_75_0");
/// CODE
            
            if (ap_prophecy_text != "default")
            {
                extflag = "ap";
                y += 48;
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER
            textstring[0] = stringsetloc("THE LORD OF SCREENS#CLEAVED RED BY BLADE.", "scr_prophecytext_slash_scr_prophecytext_gml_78_0");
/// CODE
            
            if (ap_prophecy_text != "default")
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END

/// AFTER
            textstring[0] = stringsetloc("JOCKINGTON GROWS THE BEARD.", "scr_prophecytext_slash_scr_prophecytext_gml_84_0");
/// CODE
            
            if (ap_prophecy_text != "default" && room != room_dw_church_minorlegend)
            {
                extflag = "ap";
                textstring[0] = ap_prophecy_text;
            }
/// END