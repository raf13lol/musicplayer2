function playlist_init()
{
    if (!directory_exists(PLAYLISTS_DIRECTORY))
        directory_create(PLAYLISTS_DIRECTORY);
    
    global.playlists = {};
    
    var file = file_find_first(PLAYLISTS_DIRECTORY + "*.json", fa_directory);
    while (file != "")
    {
        var filename = file;
        var json;
        try 
        {
        	json = json_parse(file_text_read_all(PLAYLISTS_DIRECTORY + file));
        }
        catch (_) 
        {
        	json = {};
        }
        
        file = file_find_next();
        
        if (!struct_exists(json, "name") || !struct_exists(json, "songs"))
            continue;
        
        var name = json.name;
        var songs = json.songs;
        if (typeof(name) != "string" || typeof(songs) != "array" || array_length(songs) == 0)
            continue;
        
        var all_elements_are_string = array_all(songs, function (e, i) 
        { 
            return typeof(e) == "string"; 
        });
        if (!all_elements_are_string)
            continue;
        
        var abs_songs = [];
        
        var len = array_length(songs);
        var combined_dirs_len = array_length(global.sf_combined_directories);
        for (var i = 0; i < len; i++)
        {
            var song = songs[i];
            
            for (var j = 0; j < combined_dirs_len; j++)
            {
                var dir = global.sf_combined_directories[j];
                var fname = dir + song;
                if (!file_exists(fname))
                    continue;
                
                array_push(abs_songs, fname);
                break;
            }
        }
            
        if (array_length(abs_songs) == 0)
            continue;
        
        global.playlists[$ name] = {filename, songs: abs_songs};
    }
    
    file_find_close();
    
    global.playlist_names = struct_get_names(global.playlists);
    
    if (!file_exists(PLAYLISTS_INI_FILE))
        return;
    
    ini_open(PLAYLISTS_INI_FILE);
    
    var migration_playlists = ini_read_string_array("", []);
    array_foreach(migration_playlists, function(playlist)
    {
        playlist_add(playlist, ini_read_string_array(playlist, []));
    });
    
    ini_close();
    
    file_delete(PLAYLISTS_INI_FILE);
}