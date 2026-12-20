if (state == WriterState.complete)
    exit;

var dt = min(delta_time / 1000000, 0.1);
sound_timer = max(0, sound_timer - dt);
var page = render_pages[page_index];
var glyph_count = array_length(page.glyphs);
var scale = min(display_get_gui_width() / 256, display_get_gui_height() / 192);
var screen_x = (display_get_gui_width() - 256 * scale) * 0.5;
var screen_y = (display_get_gui_height() - 192 * scale) * 0.5;
var pointer_x = (device_mouse_x_to_gui(0) - screen_x) / scale;
var pointer_y = (device_mouse_y_to_gui(0) - screen_y) / scale;
var clicked = mouse_check_button_pressed(mb_left)
    && pointer_x >= 0 && pointer_x < 256 && pointer_y >= 0 && pointer_y < 192;
var advance = keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_space)
    || keyboard_check_pressed(ord("Z"))
    || clicked;

if (gamepad_is_connected(0))
    advance = advance || gamepad_button_check_pressed(0, gp_face1);

if (control_wait > 0)
{
    control_wait = max(0, control_wait - dt);
    if (control_wait > 0)
        exit;
}

if (state == WriterState.paused)
{
    if (advance)
    {
        reveal_timer = 0;
        state = WriterState.writing;
    }
    exit;
}

if (state == WriterState.writing)
{
    reveal_timer -= dt;
    var skip_text = advance;
    if (skip_text)
        is_talking = false;
    var blip_sound = noone;
    while ((reveal_timer <= 0 || skip_text) && visible_characters < glyph_count)
    {
        var glyph = page.glyphs[visible_characters];
        visible_characters++;
        if (glyph.frame == -5)
        {
            if (instance_exists(actor))
                actor.set_pose(glyph.pose);
            continue;
        }
        if (glyph.frame == -3)
        {
            is_talking = false;
            control_wait = glyph.delay;
            reveal_timer = 0;
            break;
        }
        if (glyph.frame == -4)
        {
            is_talking = false;
            reveal_timer = 0;
            state = WriterState.paused;
            break;
        }

        if (skip_text)
            reveal_timer = 0;
        else
            reveal_timer += glyph.delay;

        is_talking = glyph.talk && glyph.delay > 0 && !skip_text;
        if (glyph.frame >= 0 && glyph.delay > 0 && !skip_text)
            blip_sound = glyph.sound;
    }

    if (blip_sound != noone && sound_timer == 0)
    {
        audio_play_sound(blip_sound, 0, false);
        sound_timer = 0.055;
    }

    if (state == WriterState.writing && visible_characters >= glyph_count
        && reveal_timer <= 0 && control_wait == 0)
    {
        state = WriterState.waiting;
        is_talking = false;
        wait_timer = 0;
    }
    exit;
}

wait_timer += dt;
var automatic = page.auto_delay >= 0 && wait_timer >= page.auto_delay;
if (advance || automatic)
{
    if (advance && !automatic)
        audio_play_sound(snd_se005, 0, false);

    if (page_index + 1 < array_length(render_pages))
        load_page(page_index + 1);
    else
    {
        state = WriterState.complete;
        is_talking = false;
        if (next_room != noone)
            room_goto(next_room);
    }
}
