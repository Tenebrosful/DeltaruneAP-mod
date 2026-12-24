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