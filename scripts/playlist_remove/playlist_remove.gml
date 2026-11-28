function playlist_remove(name)
{
    var index = array_get_index(global.playlist_names, name);
    if (index == -1)
        return;
    
    var filename = PLAYLISTS_DIRECTORY + global.playlists[$ name].filename;
    if (file_exists(filename))
        file_delete(filename);
    
    array_delete(global.playlist_names, index, 1);
    variable_struct_remove(global.playlists, name);
}