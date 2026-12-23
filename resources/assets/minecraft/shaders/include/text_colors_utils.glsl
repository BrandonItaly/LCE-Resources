vec3 replaceTextColor(vec3 color) {
    ivec3 rgb = ivec3(color * 255.0 + 0.5);
    int key = (rgb.r << 16) | (rgb.g << 8) | rgb.b;
    switch (key) {
        case 0xAAAAAA: return gray;
        case 0x2A2A2A: return gray * 0.25;
        case 0xFFFFFF: return white;
        case 0x3F3F3F: return white * 0.25;
        case 0x404040: return title_text_color;
        case 0x101010: return title_text_color * 0.25;
        case 0xE0E0E0: return body_text_color;
        case 0x383838: return body_text_color * 0.25;
        case 0x80FF20: return experience_text_color;
        case 0x203F08: return experience_text_color * 0.25;
        default: return color;
    }
}
