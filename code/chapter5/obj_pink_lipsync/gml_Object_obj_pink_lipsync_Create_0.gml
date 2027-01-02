/// IMPORT
trackpos = 0;
last_trackpos = 0;
safety_timer = 0;
songname = "pink.ogg";
song_length = 184.666;
notetime = [];
noteend = [];
maxnote = 0;
bpm = 180;
ftime = [];
fend = [];
always_lipsync = false;

if (global.AP_ost_shuffle)
{
    songname = mus_get_name(global.batmusic[0]);
    song_length = audio_sound_length(global.batmusic[0]);
}

AP_load_song(songname);

switch (songname)
{
    case "pink.ogg":
        ftime = [40, 106.67];
        fend = [74.67, 184];
        break;
    
    case "Flowerman_Arrangement.ogg":
        ftime = [23.62, 143.62];
        fend = [72.38, 192.01];
        break;
    
    case "ch3_karaoke_full.ogg":
    case "ch3_karaoke_no_guitar.ogg":
        ftime = [15.91, 99.91, 149.48];
        fend = [37.57, 133.83, 171.13];
        break;

    case "tenna_battle.ogg":
        ftime = [18.65, 86.76];
        fend = [75.41, 162.97];
        break;
    
    case "4rd_sanctuary.ogg":
    case "4rd_sanctuary_noguit.ogg":
        ftime = [29.25, 40.50];
        fend = [33.15, 61.65];
        break;
    
    case "rhythm_3rd_sanctuary_guit.ogg":
    case "rhythm_3rd_sanctuary_noguit.ogg":
        for (var i = 0; i < 2; i++)
        {
            if (global.AP_custom_looppoint_data[i].songname == songname)
            {
                if (global.AP_custom_looppoint_data[i].enabled)
                {
                    ftime = [28.24, 96.18];
                    fend = [73.24, 129.53];
                }
                break;
            }
        }
        break;
    
    case "cybercity.ogg":
        ftime = [36.12, 49.14];
        fend = [37.89, 75.79];
        break;
    
    case "cybercity_old.ogg":
        ftime = [34.31, 46.69];
        fend = [36, 72];
        break;
    
    case "spamton_meeting.ogg":
        ftime = [18.95];
        fend = [40.34];
        break;
    
    case "spamton_battle.ogg":
        ftime = [28.18];
        fend = [65.43];
        break;
    
    case "mansion.ogg":
        ftime = [18];
        fend = [20.40];
        break;
    
    case "rouxls_battle.ogg":
        ftime = [26.48, 55.34];
        fend = [28.97, 58.66];
        break;
    
    case "spamton_neo_mix_ex_wip.ogg":
        ftime = [13.71, 67.71, 135.43];
        fend = [54.86, 123.43, 140.46];
        break;
    
    case "ch2_credits.ogg":
        ftime = [12.59];
        fend = [58.74];
        break;
    
    case "knight.ogg":
        ftime = [6.10, 19.12];
        fend = [13.02, 116.75];
        break;
    
    case "church_wip.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "second_church.ogg":
    case "church_zone2_alt_longer_test.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "church_zone3.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "titan_pre.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "titan_tower.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "titan_spawn.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "titan_battle.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "ch4_credits.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "flowery_iog_extended.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "happy_town.ogg":
        ftime = [];
        fend = [];
        break;
    
    case "dontforget.ogg":
    case "THE_HOLY.ogg":
    case "ch3_tvtime.ogg":
    case "ch3_tvtime_guitar.ogg":
    case "church_hymn.ogg":
    case "dark_place.ogg":
    case "the_dark_truth.ogg":
    case "catti_confession.ogg":
    case "bratty_confession.ogg":
    case "flowery_iog.ogg":
    case "kikky_upgrade.ogg":
    case "flashback_excerpt.ogg":
    case "ch5_weird_monologue_deep.ogg":
    case "ch5_weird_monologue.ogg":
    case "dogroom.ogg":
    case "inukuma_wip.ogg":
    case "jitterbug.ogg":
    case "jitterbug_muffled.ogg":
        always_lipsync = true;
        break;
    
    default:
        break;
}

findex = 0;
fcount = array_length(ftime);
length_string = scr_string_format_time(song_length, 2);
noteindex = 0;
lipsync = false;
laststate = false;
singing = false;
note_buffer = 1/30;
looped = false;
init = false;
debug = false;
depth = obj_pink_enemy.depth + 1000;
update_sprite = false;
