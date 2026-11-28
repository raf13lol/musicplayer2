function get_random_base64(byte_count)
{
    var buffer = buffer_create(byte_count, buffer_fixed, 1);
    
    repeat (byte_count)
        buffer_write(buffer, buffer_u8, irandom_range(0x00, 0xff));
    
    var out = buffer_base64_encode(buffer, 0, byte_count);
    buffer_delete(buffer);
    
    return string_replace_all(out, "/", "-");
}