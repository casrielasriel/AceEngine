if (sprite_index == -1)
    exit;

var gui_width = display_get_gui_width();
var gui_height = display_get_gui_height();
var scale = min(gui_width / 256, gui_height / 192);
var screen_x = (gui_width - 256 * scale) * 0.5;
var screen_y = (gui_height - 192 * scale) * 0.5;
draw_sprite_ext(sprite_index, frame_index, screen_x + x * scale, screen_y + y * scale,
    scale, scale, 0, image_blend, image_alpha);
