/// PATCH

/// AFTER
                case "item":
                    haveroom = scr_getinventoryspace() + scr_getpocketspace();
                    break;
/// CODE
                
                case "check":
                    haveroom = true;
                    t_itemid = prizeitemid[selectedPrize];
                    break;
/// END

/// REPLACE
                msgset(0, mystring + "/%");
/// CODE
            if (prizeitemtype[selectedPrize] == "check")
                msgsetsub(0, "(* You got ~1.)/%", AP_get_location_reward_text(t_itemid));
            else
                msgset(0, mystring + "/%");
/// END

/// AFTER
        con = 4;
/// CODE
        if (prizeitemtype[selectedPrize] == "check")
            AP_sendLocation(t_itemid);
/// END