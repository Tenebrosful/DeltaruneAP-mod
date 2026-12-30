/// IMPORT
init = false;
init_lyrics = false;
current_lyric = "";
timed_lyric = "";
lyric_count = 0;
maxnote = 0;
noteindex = 0;
lyric_surface[0] = -4;
lyric_surface[1] = -4;
render_surf = -4;
lyrics_index = 0;
update_lyrics = false;
line_switch = 0;
display_lyric = "";
lyric_start_index = 0;
battle_started = false;
strength = 0;
target_alpha = 1;
trackpos = 0;
last_trackpos = 0;
safety_timer = 0;
songname = "Flowerman_Arrangement.ogg";
bpm = 160;
song_length = 192.024;
lyric_start[0] = 0;
lyric_end[0] = 0;
notetime = [];
noteend = [];
maxnote = array_length(notetime);
beat = 0;
beat_index = 0;
beattime = [];
beat_count = array_length(beattime);
lyric_time = [];
lyrics = [];
quickstart = false;
wordcount = 0;

lyric_add = function(arg0, arg1)
{
    array_push(lyric_time, arg0);
    array_push(lyrics, arg1);
    lyric_count++;
};

load_song_data = function()
{
    lyric_time = [];
    lyrics = [];
    lyric_count = 0;
    
    if (global.AP_ost_shuffle)
    {
        songname = mus_get_name(global.AP_music[0]);
        song_length = audio_sound_length(global.AP_music[0]);
    }
    
    switch (songname)
    {
        case "Flowerman_Arrangement.ogg":
            AP_load_song(songname);
            lyric_add(0, "");
            lyric_add(23.98, stringsetloc("Ten feet twen-ty the Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_53_0"));
            lyric_add(27.36, stringsetloc("Is wai-ting for the touch of his hand", "obj_flowery_lyrics_slash_Create_0_gml_54_0"));
            lyric_add(30.73, stringsetloc("Straight-en-ing pe-tals out with-out a plan", "obj_flowery_lyrics_slash_Create_0_gml_55_0"));
            lyric_add(33.73, stringsetloc("Like the eve-ry dai-ly", "obj_flowery_lyrics_slash_Create_0_gml_56_0"));
            lyric_add(35.98, stringsetloc("Wish that both-ers the Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_57_0"));
            lyric_add(39.36, stringsetloc("Could I do some-thing to make him laugh", "obj_flowery_lyrics_slash_Create_0_gml_58_0"));
            lyric_add(42.73, stringsetloc("In-side my lit-tle cham-ber made of glass", "obj_flowery_lyrics_slash_Create_0_gml_59_0"));
            lyric_add(45.73, stringsetloc("So he lived the", "obj_flowery_lyrics_slash_Create_0_gml_60_0"));
            lyric_add(47.23, stringsetloc("Flow-er Man, Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_61_0"));
            lyric_add(50.23, stringsetloc("With his heart in the sand", "obj_flowery_lyrics_slash_Create_0_gml_62_0"));
            lyric_add(53.04, stringsetloc("So he stands", "obj_flowery_lyrics_slash_Create_0_gml_63_0"));
            lyric_add(55.1, stringsetloc("To watch the whole wide world", "obj_flowery_lyrics_slash_Create_0_gml_64_0"));
            lyric_add(57.92, stringsetloc("From a can", "obj_flowery_lyrics_slash_Create_0_gml_65_0"));
            lyric_add(59.23, stringsetloc("Way up high in the sky", "obj_flowery_lyrics_slash_Create_0_gml_66_0"));
            lyric_add(62.23, stringsetloc("With the sun in his eyes", "obj_flowery_lyrics_slash_Create_0_gml_67_0"));
            lyric_add(65.04, stringsetloc("Ain't it nice", "obj_flowery_lyrics_slash_Create_0_gml_68_0"));
            lyric_add(67.1, stringsetloc("The life for-ev-er for", "obj_flowery_lyrics_slash_Create_0_gml_69_0"));
            lyric_add(70.48, stringsetloc("Flow-ers", "obj_flowery_lyrics_slash_Create_0_gml_70_0"));
            lyric_add(71.98, "");
            lyric_add(143.98, stringsetloc("Ten feet twen-ty the Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_72_0"));
            lyric_add(147.36, stringsetloc("Is wait-ing for the touch of his hand", "obj_flowery_lyrics_slash_Create_0_gml_73_0"));
            lyric_add(150.73, stringsetloc("Fall-en to pie-ces still with-out a plan", "obj_flowery_lyrics_slash_Create_0_gml_74_0"));
            lyric_add(153.73, stringsetloc("Yet the eve-ry dai-ly", "obj_flowery_lyrics_slash_Create_0_gml_75_0"));
            lyric_add(155.98, stringsetloc("Hope that pow-ered the Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_76_0"));
            lyric_add(159.36, stringsetloc("Would nev-er cow-er off of its path", "obj_flowery_lyrics_slash_Create_0_gml_77_0"));
            lyric_add(162.73, stringsetloc("Even if bro-ken I am more than glass", "obj_flowery_lyrics_slash_Create_0_gml_78_0"));
            lyric_add(165.73, stringsetloc("So he lived the", "obj_flowery_lyrics_slash_Create_0_gml_79_0"));
            lyric_add(167.23, stringsetloc("Flow-er Man, Flow-er Man", "obj_flowery_lyrics_slash_Create_0_gml_80_0"));
            lyric_add(170.23, stringsetloc("With his heart in the sand", "obj_flowery_lyrics_slash_Create_0_gml_81_0"));
            lyric_add(173.04, stringsetloc("So he stands", "obj_flowery_lyrics_slash_Create_0_gml_82_0"));
            lyric_add(175.1, stringsetloc("To watch the whole wide world", "obj_flowery_lyrics_slash_Create_0_gml_83_0"));
            lyric_add(177.92, stringsetloc("From a can", "obj_flowery_lyrics_slash_Create_0_gml_84_0"));
            lyric_add(179.23, stringsetloc("Way up high in the sky", "obj_flowery_lyrics_slash_Create_0_gml_85_0"));
            lyric_add(182.23, stringsetloc("With the sun in your eyes", "obj_flowery_lyrics_slash_Create_0_gml_86_0"));
            lyric_add(185.04, stringsetloc("Ain't it nice", "obj_flowery_lyrics_slash_Create_0_gml_87_0"));
            lyric_add(187.1, stringsetloc("The life for-ev-er for", "obj_flowery_lyrics_slash_Create_0_gml_88_0"));
            lyric_add(190.48, stringsetloc("Flow-ers", "obj_flowery_lyrics_slash_Create_0_gml_89_0"));
            lyric_add(191.98, "");
            beattime = [48.19, 48.56, 48.94, 49.31, 49.67, 50.04, 50.42, 50.79, 51.17, 51.54, 51.92, 52.29, 52.67, 53.04, 53.42, 53.79, 54.17, 54.54, 54.92, 55.29, 55.67, 56.04, 56.42, 56.79, 57.17, 57.54, 57.92, 58.29, 58.5, 58.78, 59.25, 59.53, 60.17, 60.54, 60.92, 61.29, 61.67, 62.04, 62.42, 62.79, 63.17, 63.54, 63.92, 64.29, 64.67, 65.04, 65.42, 65.79, 66.17, 66.54, 66.92, 67.29, 67.67, 68.04, 68.42, 68.79, 69, 69.09, 69.19, 69.28, 69.38, 69.47, 69.56, 69.66, 69.75, 69.84, 69.94, 70.03, 70.12, 70.22, 70.31, 70.41, 70.5, 71.25, 168.19, 168.56, 168.94, 169.31, 169.67, 170.04, 170.42, 170.79, 171.17, 171.54, 171.92, 172.29, 172.67, 173.04, 173.42, 173.79, 174.17, 174.54, 174.92, 175.29, 175.67, 176.04, 176.42, 176.79, 177.17, 177.54, 177.92, 178.29, 178.5, 178.78, 179.25, 179.53, 180.17, 180.54, 180.92, 181.29, 181.67, 182.04, 182.42, 182.79, 183.17, 183.54, 183.92, 184.29, 184.67, 185.04, 185.42, 185.79, 186.17, 186.54, 186.92, 187.29, 187.67, 188.04, 188.42, 188.79, 189, 189.09, 189.19, 189.28, 189.38, 189.47, 189.56, 189.66, 189.75, 189.84, 189.94, 190.03, 190.12, 190.22, 190.31, 190.41, 190.5];
            break;
        
        case "ch3_karaoke_full.ogg":
        case "ch3_karaoke_no_guitar.ogg":
            randomise();
            var random = irandom(4);
            AP_load_song(songname);
            lyric_add(0, "");
            lyric_add(15.92, random == 4 ? stringset("WHEN THE HAP-PY HEART IS SMIL-ING") : stringset("WHEN THE DE-MON HEART IS CRY-ING"));
            lyric_add(18.26, random == 4 ? stringset("AND THE SUN IS SHIN-ING BRIGHT") : stringset("AND THE BLOOD IS GUSH-ING BRIGHT"));
            lyric_add(20.87, random == 4 ? stringset("RAISE UP YOUR HAT FOR A FU-NNY SIGHT") : stringset("RAISE UP YOUR BAT FOR THE BUR-NING FIGHT"));
            lyric_add(24.4, random == 4 ? stringset("WHEN YOUR CAT IS SLOW-LY SIGH-ING") : stringset("WHEN YOUR HOPE IS SLOW-LY DY-ING"));
            lyric_add(26.6, random == 4 ? stringset("AND ITS FUR IS LOOK-ING WHITE") : stringset("AND YOUR FU-TURE'S LOST ITS RIGHTS"));
            lyric_add(29.34, random == 4 ? stringset("MAKE SURE TO CHECK YOUR MAT FOR MITES") : stringset("RAISE UP YOUR BAT AND FACE THE FRIGHT"));
            lyric_add(33.26, "");
            lyric_add(33.53, random == 4 ? stringset("LET'S GET YOUR FRIENDS AND FLY A KITE") : stringset("LET'S KNOCK EM DEAD IN-TO THE NIGHT"));
            lyric_add(37.66, "");
            lyric_add(100.16, stringset("Come fol-low me in-to the dark"));
            lyric_add(102.77, stringset("With your heart as the ark"));
            lyric_add(104.86, stringset("Which shall shine you the way"));
            lyric_add(108.51, stringset("Be-cause I'm with you in the dark"));
            lyric_add(111.13, stringset("With your heart as my mark"));
            lyric_add(113.08, stringset("Which shall guide you the way,"));
            lyric_add(115.69, stringset("through the waves"));
            lyric_add(116.95, stringset("Come fol-low me in-to the dark"));
            lyric_add(119.46, stringset("With your heart as the ark"));
            lyric_add(121.42, stringset("Which shall shine you the way"));
            lyric_add(125.3, stringset("Be-cause I'm with you in the dark"));
            lyric_add(127.82, stringset("With your heart as my mark"));
            lyric_add(129.76, stringset("Which shall guide you the way,"));
            lyric_add(132.37, stringset("through the waves"));
            lyric_add(133.81, "");
            lyric_add(149.48, random == 4 ? stringset("WHEN THE SLEE-PY DUCK IS CRY-ING") : stringset("WHEN THE DE-MON HEART IS CRY-ING"));
            lyric_add(151.73, random == 4 ? stringset("AND THE MOM IS KISS GOOD-NIGHT") : stringset("AND THE BLOOD IS GUSH-ING BRIGHT"));
            lyric_add(154.42, random == 4 ? stringset("RAISE UP YOUR BAT FOR BASE-BALL DE-LIGHT") : stringset("RAISE UP YOUR BAT FOR THE BUR-NING FIGHT"));
            lyric_add(157.95, random == 4 ? stringset("WHEN YOUR PAN-CAKE'S SLOWLY FRY-ING") : stringset("WHEN YOUR HOPE IS SLOW-LY DY-ING"));
            lyric_add(160.08, random == 4 ? stringset("AND YOUR FU-TURE'S REA-LLY BRIGHT") : stringset("AND YOUR FU-TURE'S LOST ITS RIGHTS"));
            lyric_add(162.8, random == 4 ? stringset("BRING EX-TRA SMORES TO THE CAMP-SITE") : stringset("RAISE UP YOUR BAT AND FACE THE FRIGHT"));
            lyric_add(166.95, random == 4 ? stringset("I BET MY FRIENDS STILL WANT A BITE") : stringset("LET'S KNOCK EM DEAD IN-TO THE NIGHT"));
            lyric_add(172, "");
            beattime = [100.17, 100.43, 100.70, 100.96, 101.22, 101.48, 101.74, 102, 102.26, 102.52, 102.78, 103.04, 103.30, 103.57, 103.83, 104.09, 104.35, 104.61, 104.87, 105.13, 105.39, 105.65, 105.91, 106.17, 106.43, 106.70, 106.96, 107.22, 107.48, 107.74, 108, 108.26, 108.52, 108.78, 109.04, 109.30, 109.57, 109.83, 110.09, 110.35, 110.61, 110.87, 111.13, 111.39, 111.65, 111.91, 112.17, 112.43, 112.70, 112.96, 113.22, 113.48, 113.74, 114, 114.26, 114.52, 114.78, 115.04, 115.30, 115.57, 115.83, 116.09, 116.35, 116.61, 116.87, 117.13, 117.39, 117.65, 117.91, 118.17, 118.43, 118.70, 118.96, 119.22, 119.48, 119.74, 120, 120.26, 120.52, 120.78, 121.04, 121.30, 121.57, 121.83, 122.09, 122.35, 122.61, 122.87, 123.13, 123.39, 123.65, 123.91, 124.17, 124.43, 124.70, 124.96, 125.22, 125.48, 125.74, 126, 126.26, 126.52, 126.78, 127.04, 127.30, 127.57, 127.83, 128.09, 128.35, 128.61, 128.87, 129.13, 129.39, 129.65, 129.91, 130.17, 130.43, 130.70, 130.96, 131.22, 131.48, 131.74, 132, 132.26, 132.52, 132.78, 133.04, 133.30];
            break;
        
        case "dontforget.ogg":
            AP_load_song(songname);
            lyric_add(0, "");
            lyric_add(1.92, stringset("When the"));
            lyric_add(3.56, stringset("light is run-ning low"));
            lyric_add(5.87, stringset("And the sha-dows start to grow"));
            lyric_add(9.04, stringset("And the pla-ces that you know"));
            lyric_add(12.02, stringset("Seem like fan-ta-sy"));
            lyric_add(15.96, "");
            lyric_add(17.50, stringset("There's a"));
            lyric_add(19.23, stringset("Light in-side your soul"));
            lyric_add(21.44, stringset("That's still shi-ning in the cold"));
            lyric_add(24.52, stringset("With the truth"));
            lyric_add(26.63, stringset("The pro-mise in our hearts"));
            lyric_add(33.65, "");
            lyric_add(34.42, stringset("Don't for-get"));
            lyric_add(36.25, stringset("I'm with you in the dark"));
            lyric_add(44.62, "");
            break;
        
        default:
            notetime = [];
            noteend = [];
            maxnote = 0;
            break;
    }
    
    beat_count = array_length(beattime);
};
