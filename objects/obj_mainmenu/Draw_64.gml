var gui_width = display_get_gui_width();
var gui_height = display_get_gui_height();

var scale = min(gui_width / 256, gui_height / 192);
var screen_x = (gui_width - 256 * scale) * 0.5;
var screen_y = (gui_height - 192 * scale) * 0.5;

var bg_scale = max(gui_width / 256, gui_height / 192);
var bg_width = 256 * bg_scale;
var bg_height = 192 * bg_scale;
var bg_x = (gui_width - bg_width) * 0.5;
var bg_y = (gui_height - bg_height) * 0.5;

var previous_colour = draw_get_colour();
var previous_alpha = draw_get_alpha();

draw_set_alpha(1);
draw_set_colour(c_black);
draw_rectangle(0, 0, gui_width, gui_height, false);

draw_sprite_ext(spr_title_courtroom, 0, bg_x, bg_y, bg_scale, bg_scale, 0, c_white, 1);

var logo_scale = 88 / 909;
var logo_width = 1263 * logo_scale;
draw_sprite_part_ext(spr_logo, 0, 248, 0, 1263, 909,
    screen_x + (256 - logo_width) * 0.5 * scale, screen_y + 3 * scale,
    scale * logo_scale, scale * logo_scale, c_white, 1);

for (var i = 0; i < array_length(labels); i++)
{
    var button_x = screen_x + button_left * scale;
    var button_y = screen_y + (button_top + i * button_spacing) * scale;
    var frame = i * 2 + (i == selection);
    draw_sprite_ext(spr_title_buttons, frame, button_x, button_y,
        scale, scale, 0, c_white, 1);
}

draw_set_colour(c_black);
draw_set_alpha(max(1 - intro, transition));
draw_rectangle(0, 0, gui_width, gui_height, false);
draw_set_colour(previous_colour);
draw_set_alpha(previous_alpha);
