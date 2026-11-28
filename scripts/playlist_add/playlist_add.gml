function playlist_add(name, songs)
{
    var relative_songs = [];
    var song_count = array_length(songs);
    
    for (var i = 0; i < song_count; i++)
    {
        array_push(
            relative_songs, 
            filename_handle_relative_path(
                songs[i], 
                global.sf_combined_directories
            )
        );
    }
    
    array_push(global.playlist_names, name);
    var filename = filename_cleanse(name) + "_" + get_random_base64(8) + ".json";
    
    global.playlists[$ name] = { 
        songs: variable_clone(songs), 
        filename 
    };
    
    var data = {name, songs: relative_songs};
    file_text_write_all(PLAYLISTS_DIRECTORY + filename, json_stringify(data, true));
}