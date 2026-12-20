if (state == WriterState.complete)
    exit;

var gui_width = display_get_gui_width();
var gui_height = display_get_gui_height();
var scale = min(gui_width / 256, gui_height / 192);
var screen_x = (gui_width - 256 * scale) * 0.5;
var screen_y = (gui_height - 192 * scale) * 0.5;
var box_y = screen_y + 128 * scale;
var page = render_pages[page_index];
var previous_colour = draw_get_colour();
var previous_alpha = draw_get_alpha();

var previous_blend = gpu_get_blendmode_ext_sepalpha();
gpu_set_blendmode_ext_sepalpha(bm_zero, bm_inv_src_alpha, bm_zero, bm_one);
draw_sprite_ext(spr_ui_dialogueframe, 0, screen_x, box_y, scale, scale, 0, c_white, 9 / 16);
gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_one, bm_zero, bm_one);
draw_sprite_ext(spr_ui_dialogueframe, 0, screen_x, box_y, scale, scale, 0, c_white, 1);
gpu_set_blendmode_ext_sepalpha(previous_blend);
draw_set_alpha(1);

if (page.speaker != noone)
    draw_sprite_ext(page.speaker, 0, screen_x, box_y - 16 * scale,
        scale, scale, 0, c_white, 1);

if (state != WriterState.complete)
{
    for (var i = 0; i < visible_characters; i++)
    {
        var glyph = page.glyphs[i];
        if (glyph.frame < 0)
            continue;

        var glyph_x = screen_x + (9 + glyph.x) * scale;
        var glyph_y = box_y + (6 + glyph.y) * scale;
        var frame = glyph.frame + glyph.palette * glyph_count_per_palette;
        draw_sprite_ext(spr_font_dialogue, frame, glyph_x, glyph_y,
            scale, scale, 0, glyph.colour, 1);
    }
}

if (state == WriterState.waiting && page.auto_delay < 0)
{
    var marker_step = floor(current_time / 50) mod 6;
    var marker_offset = marker_step <= 3 ? marker_step : 6 - marker_step;
    draw_sprite_ext(spr_ui_continuearrow, 0, screen_x + (243 + marker_offset) * scale,
        box_y + 42 * scale, scale, scale, 0, c_white, 1);
}

draw_set_colour(previous_colour);
draw_set_alpha(previous_alpha);
