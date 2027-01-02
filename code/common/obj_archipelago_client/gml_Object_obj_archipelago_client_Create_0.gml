/// IMPORT
persistent = 1;
wss = 7;
ws = 6;

instance_create_depth(0, 0, -15000, obj_archipelago_toast_notificator);

global.AP_ENUM_CHOSEN_ROUTE = {
    UNKNOWN: -1,
    ALL_RECRUITS: 0,
    SIDE_B: 1,
    BOTH_ROUTES: 2,
    NEUTRAL_ROUTE: 3
}

global.AP_ENUM_RANDOMIZE_CHAPTER = {
    IN_ORDER: 0,
    RANDOMIZED: 1,
    ALL_UNLOCKED: 2
}

global.AP_ENUM_CONNECTION_STATE = {
    ERROR_GETTING_DATAPACKAGE: -4,
    ERROR_TIMEOUT: -3,
    ERROR_CONNECTION_REFUSED: -2,
    ERROR_CREATING_SOCKET: -1,
    DISCONNECTED: 0,
    TRYING_TO_CONNECT: 1,
    AWAITING_ARCHIPELAGO_RESPONSE: 2,
    GOT_ROOMINFO : 3,
    CONNECTED: 4,
    WAITING_FOR_SCOUTING: 5,
    GOT_SCOUTING: 6,
    GOT_DATA_PACKAGE: 7,
    READY: 8
}

global.AP_version = #GetClientVersion();
global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.DISCONNECTED;
global.AP_heartbeat_timer = 10 * 30;
global.AP_socket = -1;
global.AP_name = "Player";
global.AP_slot = 0;
global.AP_team = 0;
global.AP_player_names = ["Archipelago"];
global.AP_slotinfo = ["Archipelago"];
global.AP_scouting_raw = undefined;
global.AP_data_package_raw = undefined;
global.AP_id_to_itemname = undefined;
global.AP_max_chapter = 5;
global.AP_server = "127.0.0.1";
global.AP_port = 38281;
global.AP_password = "";
global.AP_secure = false;
global.AP_connect_deadline = 10 * 30;
global.AP_item_from_server = [];
global.AP_special_textboxes_waiting = [];
global.AP_item_in_battle_waiting = [];
global.AP_is_receiving_items = false;
global.AP_game_start_post_connexion_done = false;
global.AP_current_route = global.AP_ENUM_CHOSEN_ROUTE.UNKNOWN;
global.AP_route_from_settings = global.AP_ENUM_CHOSEN_ROUTE.UNKNOWN;
global.AP_is_first_sync = true;
global.AP_locations_during_disconnect = [];
global.AP_shadow_mantle_holder_as_secret_boss = false;
global.AP_better_odds = false;
global.AP_pink_twin_ribbon_unnerf = true;
global.AP_have_starwalker = false;
global.AP_chapter_1_recruit = false;
global.AP_deathlink = false;
global.AP_deathlink_protected = false;
global.AP_deathlink_infos = {source: undefined, cause: undefined, time: undefined, uuid: undefined};
global.AP_deathlink_group = "";
global.AP_damagelink = false;
global.AP_damagelink_protected = false;
global.AP_damagelink_infos = {source: undefined, uuid: undefined, damage_points: undefined, time: undefined};
global.AP_damagelink_group = "";
global.AP_ost_mapping_main = {};
global.AP_ost_mapping_nongerson = {};
global.AP_ost_mapping = global.AP_ost_mapping_main;
global.AP_ost_shuffle = false;

custom_looppoint = function(arg0, arg1) constructor
{
    songname = arg0;
    looppoint = arg1;
    enabled = ini_read_real("OST_SHUFFLE", "LOOPPOINT_" + string_upper(string_trim_end(arg0, [".ogg"])), true);
};

ini_open("true_config.ini");
global.AP_ost_shuffle_nongerson = ini_read_real("OST_SHUFFLE", "NONGERSON", true);
global.AP_custom_looppoint_data = [
    new custom_looppoint("rhythm_3rd_sanctuary_guit.ogg", 131),
    new custom_looppoint("rhythm_3rd_sanctuary_noguit.ogg", 131),
    new custom_looppoint("kris_piano_lancer_waltz.ogg", 75.5),
    new custom_looppoint("kris_piano_last_prophecy.ogg", 54),
    new custom_looppoint("kris_piano_lower.ogg", 41),
    new custom_looppoint("kris_piano_prophecy.ogg", 32.5),
    new custom_looppoint("kris_piano_quiz.ogg", 13),
    new custom_looppoint("kris_piano_rouxls.ogg", 47),
    new custom_looppoint("kris_piano_sevenfour.ogg", 66),
    new custom_looppoint("kris_piano_shop.ogg", 49),
    new custom_looppoint("kris_piano_waitingroom.ogg", 89)
];
ini_close();

global.AP_secret_bosses_mandatory = false;
global.AP_unlock_fun_gang_actions = true;
global.AP_remove_starting_equipment = true;
global.AP_allow_doom_board_without_all_characters = false;
global.AP_include_unused_items = 0;
global.AP_unlock_characters = false;
global.AP_unlock_kris = false;
global.AP_macguffin_required = [];
global.AP_completed_chapters = {};
global.AP_include_chapters = [];
global.AP_balancing = false;
global.AP_multiworld = "";
global.AP_all_locations_ids = [];
global.AP_remaining_locations = [];
global.AP_connection_errors = undefined;
global.AP_sync = true;
global.AP_sync_output_done = false;
global.AP_received_datapackage = 0;
global.AP_requested_datapackage = 0;
global.AP_resquest_list = [];
global.AP_last_datapackage_requested = "";
global.AP_colors = 
{
    filler: "00FFFF",
    progression: "800080",
    useful: "0000FF",
    trap: "FF0000",
    useful_progression: "FFFF00"
};
global.AP_item_offset =
{
    keyitem: 10000,
    armor: 20000,
    weapon: 30000,
    money: 40000,
    progressive: 50000,
    character_unlock: 60000,
    macguffin: 70000,
    ch3_points: 80000,
    chapter_unlock: 90000,
    other_unlock: 100000, // Currently fun gang actions unlock
    flowery_dollar: 110000,
    trap: 200000,
};
global.AP_other_games = ["<archipelago>", "DELTARUNE"]
global.AP_progressive_area_unlocks = 0
global.AP_progressive_weapons = {
    kris: true,
    susie: true,
    ralsei: true,
    noelle: true,
}
global.custom_flags_indexes = {
    chapter1_encounter_defeated: 1,
    chapter1_attack_plus_gained: 2,
    use_bake_sale_ticket: 5,
    broken_key_part_count: 6,
    diamond_stand_bought: 7,
    heart_stand_bought: 8,
    castle_key_used: 9,
    got_spincake_ch2: 10,
    safety_vest_used: 11,
    mannequin_bought: 12,
    mansion_reservation_used: 13,
    shadow_crystal_amount: 14,
    took_emptydisk: 15,
    used_keygen: 16,
    bought_thornring: 18,
    ch3_warp_state: 21,
    SWORD_progression: 22,
    lancer_board_2_blocker_state: 23,
    used_VIP_pass: 24,
    got_ICE_KEY: 25,
    got_SHELTER_KEY: 26,
    saved_ramb: 27,
    remote_battery_used: 28,
    ap_prophecy_viewed: 30,
    gerson_fought: 32,
    discovered_ch2_leave_dw: 36,
    discovered_ch4_leave_dw: 37,
    got_jackenstein_gift: 38,
    accepted_dark_sanctuary_skip: 39,
    skipped_dark_sanctuary: 40,
    discovered_ch5_leave_dw: 41,
    ch5_shortcut_door_state: 42,
    ch5_talked_about_ycomplist: 43,
    ch5_talked_about_gcomplist: 44,
    ch5_used_ycomplist: 45,
    ch5_used_gcomplist: 46,
    ch5_unnecessary_evidence_gathered: 47,
    ch5_helped_final_orange: 48,
    ch5_opened_first_chest: 49, // Yeah i don't like this one either
    light_world_reminder: 50,
    gimme_noelle: 51,
    ch5_hospital_pillar_return_room: 52,
}

for (var chapter = 1; chapter <= global.AP_max_chapter; chapter++)
{
    global.AP_chapter_unlocked[chapter - 1] = false;
    global.AP_include_chapters[chapter - 1] = false;
    global.AP_macguffin_required[chapter - 1] = 0;
}

global.AP_loaded_unlocked_chapter = false;

step = 0;

randomise();

event_user(0);

if (!file_exists("ap_settings.json"))
{
    ap_settings_struct = 
    {
        server: "archipelago.gg",
        port: "38281",
        name: "Player",
        password: "",
        settings: 
        {
            colors: global.AP_colors
        },
        uuid: generate_uuidv4()
    };
    ap_setting_json = json_stringify(ap_settings_struct);
    var file = file_text_open_write("ap_settings.json");
    file_text_write_string(file, ap_setting_json);
    file_text_close(file);
}

ap_settings = AP_read_settings_file();
global.AP_server = ap_settings.server;
global.AP_port = ap_settings.port;
global.AP_name = ap_settings.name;
global.AP_password = ap_settings.password;
global.AP_colors = ap_settings.settings.colors;

if (variable_struct_exists(ap_settings, "uuid") && ap_settings.uuid != "EC0EE80E-B5CB-4148-BA5F-0FB2177F0707")
{
    global.AP_uuid = ap_settings.uuid;
}
else
{
    global.AP_uuid = generate_uuidv4()
}