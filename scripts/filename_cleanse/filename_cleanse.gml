function filename_cleanse(filename)
{
    var new_filename = filename;
    var bad_characters = ["/"];
    switch (os_type) 
    {
        default: bad_characters = ["/"]; break;
        case os_macosx: bad_characters = ["/", ":"] break;
        case os_windows: bad_characters = ["/", ":", "<", ">", "\"", "\\", "|", "?", "*"]; break; 
    }
    
    var bad_char_count = array_length(bad_characters);
    for (var i = 0; i < bad_char_count; i++)
    {
        var bad_character = bad_characters[i];
        new_filename = string_replace_all(new_filename, bad_character, "");
    }
    
    return new_filename;
}