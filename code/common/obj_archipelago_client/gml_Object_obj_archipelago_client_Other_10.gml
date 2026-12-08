/// IMPORT

function AP_write_settings_file()
{
    ap_settings = 
    {
        server: global.AP_server,
        port: global.AP_port,
        name: global.AP_name,
        password: global.AP_password,
        settings: 
        {
            colors: global.AP_colors
        },
        uuid: global.AP_uuid
    };
    ap_setting_json = json_stringify(ap_settings);
    var file = file_text_open_write("ap_settings.json");
    file_text_write_string(file, ap_setting_json);
    file_text_close(file);
    // deathlink
    settings = 
    {
        deathLink: global.AP_deathlink,
        damageLink: global.AP_damagelink
    }
    setting_json = json_stringify(settings);
    var file = file_text_open_write(AP_get_save_folder_prefix() +  "settings.json");
    file_text_write_string(file, setting_json);
    file_text_close(file);
}

function AP_handle_old_saves()
{
    for (var i = 2; i >= 1; i--)
    {
        if (AP_copy_saves_to_new_folder(AP_get_save_folder_prefix(i)))
            break;
    }
}

function AP_copy_saves_to_new_folder(old_path)
{
    new_path = AP_get_save_folder_prefix()

    if (!directory_exists(new_path) && directory_exists(old_path))
    {
        // https://yal.cc/gamemaker-recursive-folder-copying/
        directory_create(new_path);

        files = []
        for (fname = file_find_first(old_path + "*"); fname != ""; fname = file_find_next()) {
            // don't include current/parent directory "matches":
            if (fname == ".") continue
            if (fname == "..") continue
            // push file into array
            array_push(files, fname)
        }
        file_find_close()

        for (var i = 0; i < array_length(files); i++)
        {
            from = old_path + files[i]
            to = new_path + files[i]
            file_copy(from, to)
        }

        return true;
    }
    else
    {
        return false;
    }
}

function AP_read_settings_file()
{
    var file = file_text_open_read("ap_settings.json");
    var content = file_text_read_string(file);
    file_text_close(file);
    ap_settings_struct = -1;
    
    if (content != -1)
        ap_settings_struct = json_parse(content);
    
    return ap_settings_struct;
}

function AP_read_settings_override_file()
{
    ini_open(AP_get_save_folder_prefix() + "settings_override.ini");
    global.AP_deathlink = ini_read_real("ARCHIPELAGO", "DEATH_LINK", global.AP_deathlink);
    global.AP_damagelink = ini_read_real("ARCHIPELAGO", "DAMAGE_LINK", global.AP_damagelink);
    global.AP_balancing = ini_read_real("ARCHIPELAGO", "ITEM_BALANCING", global.AP_balancing);
    global.AP_ost_shuffle = ini_read_real("ARCHIPELAGO", "OST_SHUFFLE", global.AP_ost_shuffle);
    ini_close();
    
    // these should be in AP_load_config() but they dont need to loaded everytime a save file is loaded so im putting them here
    ini_open("true_config.ini");
    global.AP_ost_shuffle_nongerson = ini_read_real("OST_SHUFFLE", "NONGERSON", true);
    for (var i = 0; i < array_length(global.AP_custom_looppoint_data[2]); i++)
    {
        global.AP_custom_looppoint_data[2][i] = ini_read_real("OST_SHUFFLE", "LOOPPOINT_" + string(i), true);
    }
    ini_close();
}

function AP_connect(isSecure = true)
{
    AP_disconnect();
    
    global.AP_secure = isSecure;
    global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.TRYING_TO_CONNECT;

    if (global.AP_server != "archipelago.gg") // temp workaround. Well "temp." if this is still how it works a year from now i guess its permanent.
        global.AP_secure = false;

    if (global.AP_secure)
        global.AP_socket = network_create_socket(wss);
    else
        global.AP_socket = network_create_socket(ws);

    isConnected = network_connect_raw_async(global.AP_socket, global.AP_server, global.AP_port);

    if (isConnected < 0)
    {
        global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.ERROR_CREATING_SOCKET;
        if (global.AP_secure)
        {
            AP_connect(false)
        }
    }
    else
    {
        global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.AWAITING_ARCHIPELAGO_RESPONSE;
    }
}

function AP_sendConnectionInfo()
{
    var APgame = "DELTARUNE";
    var tags = AP_getTags();

    var _contents = 
    {
        cmd: "Connect",
        password: global.AP_password,
        game: APgame,
        name: global.AP_name,
        uuid: global.AP_uuid,
        items_handling: UnknownEnum.Value_7,
        tags: tags,
        version: 
        {
            class: "Version",
            major: int64(global.AP_version[0]),
            minor: int64(global.AP_version[1]),
            build: int64(global.AP_version[2])
        }
    };

    AP_internal_send_packet(_contents);
}

function AP_disconnect()
{
    if (global.AP_socket != -1)
    {
        global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.DISCONNECTED;
        network_destroy(global.AP_socket);
        global.AP_socket = -1;
        global.AP_item_from_server = [];
    }
}

function AP_isAuthenticated()
{
    return global.AP_connection_state == global.AP_ENUM_CONNECTION_STATE.READY;
}

function AP_isDisconnected()
{
    return global.AP_connection_state <= global.AP_ENUM_CONNECTION_STATE.DISCONNECTED;
}

function AP_sendLocation(ids)
{
    if (!AP_isAuthenticated())
    {
        if(is_array(ids))
        {
            for (var i = 0; i < array_length(ids); i++)
            {
                array_push(global.AP_locations_during_disconnect, ids[i]);
                location_data = AP_get_location_reward_data(ids[i]);
                array_push(obj_archipelago_toast_notificator.current_notification, new AP_toast_notification(location_data.itemName, AP_item_flag_to_color(location_data.flags), location_data.playerName, true));
            }
        }
        else
        {
            array_push(global.AP_locations_during_disconnect, ids);
            location_data = AP_get_location_reward_data(ids);
            array_push(obj_archipelago_toast_notificator.current_notification, new AP_toast_notification(location_data.itemName, AP_item_flag_to_color(location_data.flags), location_data.playerName, true));
        }
    }

    var validLocations = AP_internal_verify_remaining_location_id(ids);

    if (array_length(validLocations) == 0)
        exit;

    for (var i = 0; i < array_length(validLocations); i++)
    {
        location_data = AP_get_location_reward_data(validLocations[i]);
        if (location_data.playerName != "Yourself")
        {
            array_push(obj_archipelago_toast_notificator.current_notification, new AP_toast_notification(location_data.itemName, AP_item_flag_to_color(location_data.flags), location_data.playerName, true));
        }

        for (var j = 0; j < array_length(global.AP_remaining_locations); j++)
        {
            if (global.AP_remaining_locations[j] == validLocations[i])
            {
                array_delete(global.AP_remaining_locations, j, 1)
                break;
            }
        }
    }
    
    var _contents = 
    {
        cmd: "LocationChecks",
        locations: validLocations
    };
    
    for (var i = 0; i < array_length(_contents.locations); i++)
    {
        _contents.locations[i] = int64(_contents.locations[i]);
    }

    AP_internal_send_packet(_contents);
}

function AP_completeChapter(chapter_number)
{
    chapter = {}

    if ((chapter_number == 2 || chapter_number == 5) && global.AP_current_route == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
    {
        chapter_number = string(chapter_number) + "b"
    }

    variable_struct_set(chapter, chapter_number, true)
    AP_setDataStorage("completed_chapters", chapter, "update", true)
}

function AP_getDatastoragePrefix()
{
    return string(global.AP_slot) + "_" + string(global.AP_team) + "_";
}

function AP_getDataStorage(keys, without_prefix = false)
{
    if (!AP_isAuthenticated())
        exit;

    prefixed_keys = []

    if (without_prefix)
    {
        prefixed_keys = keys
    }
    else
    {
        if (is_array(keys))
        {
            for (var i = 0; i < array_length(keys); i++)
            {
                array_push(prefixed_keys, AP_getDatastoragePrefix() + keys[i])
            }
        }
        else
        {
            array_push(prefixed_keys, AP_getDatastoragePrefix() + keys)
        }
    }

    var _contents = 
    {
        cmd: "Get",
        keys: prefixed_keys
    };

    AP_internal_send_packet(_contents);
}

function AP_setDataStorage(key, value, operation = "replace", want_reply = false, default_value = 0, without_prefix = false)
{
    if (!AP_isAuthenticated())
        exit;

    prefixed_key = without_prefix ? key : AP_getDatastoragePrefix() + key

    var _contents =
    {
        cmd: "Set",
        key: prefixed_key,
        "default": default_value,
        want_reply: want_reply,
        operations: [{operation: operation, value: value}]
    }

    AP_internal_send_packet(_contents);
}

function AP_initializeChapterCompletion()
{
    if (!AP_isAuthenticated())
        exit;

    completed_chapters = {};

    for (var chapter = 1; chapter <= global.AP_max_chapter; chapter++)
    {
        if (global.AP_include_chapters[chapter - 1])
        {
            if (chapter == 2 || chapter == 5)
            {
                if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.SIDE_B)
                {
                    variable_struct_set(completed_chapters, string(chapter) + "b", false);
                }
                else if (global.AP_route_from_settings == global.AP_ENUM_CHOSEN_ROUTE.BOTH_ROUTES)
                {
                    variable_struct_set(completed_chapters, chapter, false);
                    variable_struct_set(completed_chapters, string(chapter) + "b", false);
                }
                else
                {
                    variable_struct_set(completed_chapters, chapter, false);
                }
            }
            else
            {
                variable_struct_set(completed_chapters, chapter, false);
            }
        }
    }

    AP_setDataStorage("completed_chapters",,"default", true, completed_chapters)
}

function AP_initializeCurrentLocation()
{
    if (!AP_isAuthenticated())
        exit;

    AP_setDataStorage("current_location",,"default",, {current_chapter: -1, current_room: "unknown"})
}

function AP_goal()
{
    if (!AP_isAuthenticated())
        exit;

    var _contents = 
    {
        cmd: "StatusUpdate",
        status: int64(AP_client_status.CLIENT_GOAL)
    };

    AP_internal_send_packet(_contents);
}

function AP_sendHint(ids)
{
    if (!AP_isAuthenticated())
        exit;

    var validLocations = AP_internal_verify_location_id(ids);

    if (array_length(validLocations) == 0)
        exit;

    var _contents =
    {
        cmd: "CreateHints",
        locations: validLocations
    };

    for (var i = 0; i < array_length(_contents.locations); i++)
    {
        _contents.locations[i] = int64(_contents.locations[i]);
    }

    AP_internal_send_packet(_contents);
}

function AP_sendDeathlink(text)
{
    if (!global.AP_deathlink || global.AP_deathlink_protected)
        exit;
    
    if (!AP_isAuthenticated())
        exit;

    var _contents =
    {
        cmd: "Bounce",
        tags: [("DeathLink" + global.AP_deathlink_group)],
        data:
        {
            time: int64(current_time),
            source: global.AP_name,
            uuid: global.AP_uuid,
            cause: text
        }
    };

    AP_internal_send_packet(_contents);
}

function AP_sendDamagelink(amount)
{
    if (!AP_isAuthenticated())
        exit;

    if (!global.AP_damagelink || global.AP_damagelink_protected)
        exit;
        
    if (global.darkzone == 0)
        exit;

    if (amount <= 0)
        exit;

    if(global.chapter > 1 && instance_exists(obj_cutscene_master))
        exit;

    var _contents = 
    {
        cmd: "Bounce",
        tags: [("SharedDamage" + global.AP_damagelink_group)],
        data:
        {
            time: int64(current_time),
            source: global.AP_name,
            uuid: global.AP_uuid,
            damage_points: amount
        }
    }

    AP_internal_send_packet(_contents);
}

function AP_postScouting()
{
    global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.READY;
    
    AP_updateTags();
    AP_initializeChapterCompletion();
    AP_initializeCurrentLocation();
    AP_fill_id_to_itemname_struct();
    
    if (variable_global_exists("chapter"))
    {
        AP_game_start_post_connexion();
        AP_setDataStorage("current_location", {current_chapter: global.chapter, current_room: undefined}, "update")
    }
    else
    {
        AP_setDataStorage("current_location", {current_chapter: 0, current_room: undefined}, "update")
    }

}

function AP_fill_id_to_itemname_struct()
{
    if (array_length(global.AP_remaining_locations) == 0) exit;

    id_to_itemname_path = AP_get_save_folder_prefix() + "id_to_itemname.json"

    if (file_exists(id_to_itemname_path))
    {
        var file = file_text_open_read(id_to_itemname_path);
        var content = file_text_read_string(file);
        file_text_close(file);

        if (content != -1)
            global.AP_id_to_itemname = json_parse(content);
    }
    else
    {
        global.AP_id_to_itemname = {}
        
        if (global.AP_data_package_raw == undefined)
        {
            var file = file_text_open_read(AP_get_save_folder_prefix() + "datapackage.json");
            var content = file_text_read_string(file);
            file_text_close(file);

            if (content != -1)
                global.AP_data_package_raw = json_parse(content);
        }

        item_name_to_id = global.AP_data_package_raw.DELTARUNE.item_name_to_id

        names = variable_struct_get_names(item_name_to_id);

        for (var i = 0; i < array_length(names); i++)
        {
            var name = names[i]
            var item_id = variable_struct_get(item_name_to_id, name)
            variable_struct_set(global.AP_id_to_itemname, string(item_id), name)
        }

        if (!file_exists(id_to_itemname_path))
        {
            package_json = json_stringify(global.AP_id_to_itemname);
            var file = file_text_open_write(id_to_itemname_path);
            file_text_write_string(file, package_json);
            file_text_close(file);
        }
    }

}

function AP_sendLocationScouts(ids)
{    
    var _contents =
    {
        cmd: "LocationScouts",
        locations: ids
    };

    for (var i = 0; i < array_length(_contents.locations); i++)
    {
        _contents.locations[i] = int64(_contents.locations[i]);
    }

    AP_internal_send_packet(_contents);
}

function AP_getDataPackage(games)
{
    var _contents =
    {
        cmd: "GetDataPackage",
        games: games
    };

    AP_internal_send_packet(_contents);
}

function AP_getTags()
{
    var tags = ["AP", "NoText"]

    if global.AP_deathlink
        array_push(tags, "DeathLink")

    if global.AP_damagelink
        array_push(tags, "SharedDamage" + global.AP_damagelink_group)
    
    return tags
}

function AP_updateTags()
{
    if (!AP_isAuthenticated())
        exit;

    var tags = AP_getTags();

    var _contents = 
    {
        cmd: "ConnectUpdate",
        items_handling: 7,
        tags: tags
    };
    AP_internal_send_packet(_contents);
}

function AP_internal_send_packet(content)
{
    var arr = [content];
    data = json_stringify(arr);
    var buffer = buffer_create(string_byte_length(data), buffer_fixed, 1);
    buffer_seek(buffer, buffer_seek_start, 0);
    buffer_write(buffer, buffer_text, data);

    show_debug_message("Sending package to server")
    show_debug_message(content)
    show_debug_message(content.cmd)

    var size_send = network_send_raw(global.AP_socket, buffer, buffer_tell(buffer), 2);

    // var compressed_buffer = buffer_compress(buffer, 0, buffer_tell(buffer));
    // var size_send = network_send_raw(global.AP_socket, compressed_buffer, buffer_tell(compressed_buffer), 2);

    if (AP_isAuthenticated() && size_send < 0)
    {
        AP_heartbeat();
    }

    buffer_delete(buffer)
    // buffer_delete(compressed_buffer);
}

function AP_heartbeat()
{    
    var _contents =
    {
        cmd: "Bounce",
        tags: [""],
        data: {
        }
    };

    var arr = [_contents];
    data = json_stringify(arr);
    var buffer = buffer_create(string_byte_length(data), buffer_fixed, 1);
    buffer_seek(buffer, buffer_seek_start, 0);
    buffer_write(buffer, buffer_text, data);
    var size_send = network_send_raw(global.AP_socket, buffer, buffer_tell(buffer), 2);

    // var compressed_buffer = buffer_compress(buffer, 0, buffer_tell(buffer));
    // var size_send = network_send_raw(global.AP_socket, compressed_buffer, buffer_tell(compressed_buffer), 2);

    buffer_delete(buffer)
    // buffer_delete(compressed_buffer);

    if (size_send < 0)
    {
        show_debug_message("Failed to heartbeat, connection is probably disconnected");
        
        if (global.AP_connection_state == global.AP_ENUM_CONNECTION_STATE.GOT_SCOUTING)
        {
            global.AP_data_package_raw = undefined;
            global.AP_received_datapackage = 0;
            global.AP_requested_datapackage = 0;
            global.AP_last_datapackage_requested = "";
            AP_disconnect();
            global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.ERROR_GETTING_DATAPACKAGE;
        }
        else
        {
            AP_disconnect();
            global.AP_connection_state = global.AP_ENUM_CONNECTION_STATE.ERROR_TIMEOUT;
        }
    }
}

function AP_internal_verify_location_id(ids)
{
    var validLocations = [];

    if (is_array(ids))
    {
        for (var i = 0; i < array_length(ids); i++)
        {
            for (var ii = 0; ii < array_length(global.AP_all_locations_ids); ii++)
            {
                if (ids[i] == global.AP_all_locations_ids[ii])
                {
                    array_push(validLocations, ids[i]);
                    break;
                }
            }
        }
    }
    else
    {
        for (var i = 0; i < array_length(global.AP_all_locations_ids); i++)
        {
            if (ids == global.AP_all_locations_ids[i])
            {
                array_push(validLocations, ids);
            }
        }
    }

    return validLocations;
}

function AP_internal_verify_remaining_location_id(ids)
{
    var validLocations = [];

    if (is_array(ids))
    {
        for (var i = 0; i < array_length(ids); i++)
        {
            for (var ii = 0; ii < array_length(global.AP_remaining_locations); ii++)
            {
                if (ids[i] == global.AP_remaining_locations[ii])
                {
                    array_push(validLocations, ids[i]);
                    break;
                }
            }
        }
    }
    else
    {
        for (var i = 0; i < array_length(global.AP_remaining_locations); i++)
        {
            if (ids == global.AP_remaining_locations[i])
            {
                array_push(validLocations, ids);
            }
        }
    }

    return validLocations;
}

function AP_handle_retreived_completed_chapters(completed_chapters)
{
    is_all_chapters_completed = true;

    keys = variable_struct_get_names(completed_chapters)

    for (var i = 0; i < array_length(keys); i++)
    {
        done = variable_struct_get(completed_chapters, keys[i])

        if (!done)
        {
            is_all_chapters_completed = false;
            break;
        }
    }

    if (is_all_chapters_completed)
    {
        AP_goal();
    }
}

function AP_add_new_datapackage(data)
{
    if (global.AP_data_package_raw == undefined)
    {
        global.AP_data_package_raw = {}
    }

    game_names = variable_struct_get_names(variable_struct_get(data, "games"))
    game_name = game_names[0]

    variable_struct_set(global.AP_data_package_raw, game_name, variable_struct_get(variable_struct_get(data, "games"), game_name))
}

enum UnknownEnum
{
    Value_7 = 7,
    Value_999999 = 999999
}

enum AP_client_status
{
    CLIENT_UNKNOWN = 0,
    CLIENT_CONNECTED = 5,
    CLIENT_READY = 10,
    CLIENT_PLAYING = 20,
    CLIENT_GOAL = 30
}