var dt = min(delta_time / 1000000, 0.1);
intro = min(1, intro + dt / 0.2);
if (destination != noone)
{
    transition = min(1, transition + dt / 0.18);
    if (transition == 1)
        room_goto(destination);
    exit;
}

if (keyboard_check_pressed(ord("K")))
{
	// ignore this i was bored
    audio_play_sound(mus_pursuit, 1, false);
}

if (keyboard_check_pressed(ord("T")) && intro == 1)
{
    destination = room_dialogue_showcase;
    exit;
}

var previous_selection = selection;
var up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var confirm = keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_space)
    || keyboard_check_pressed(ord("Z"));

if (gamepad_is_connected(0))
{
    up = up || gamepad_button_check_pressed(0, gp_padu);
    down = down || gamepad_button_check_pressed(0, gp_padd);
    confirm = confirm || gamepad_button_check_pressed(0, gp_face1);
}

if (up)
    selection = (selection + array_length(labels) - 1) mod array_length(labels);
else if (down)
    selection = (selection + 1) mod array_length(labels);

var gui_width = display_get_gui_width();
var gui_height = display_get_gui_height();
var scale = min(gui_width / 256, gui_height / 192);
var screen_x = (gui_width - 256 * scale) * 0.5;
var screen_y = (gui_height - 192 * scale) * 0.5;
var pointer_x = device_mouse_x_to_gui(0);
var pointer_y = device_mouse_y_to_gui(0);
var local_pointer_x = (pointer_x - screen_x) / scale;
var local_pointer_y = (pointer_y - screen_y) / scale;
var pointer_moved = pointer_x != previous_pointer_x || pointer_y != previous_pointer_y;
hovered = -1;

for (var i = 0; i < array_length(labels); i++)
{
    var button_y = button_top + i * button_spacing;
    if (local_pointer_x >= button_left && local_pointer_x < button_left + button_width
        && local_pointer_y >= button_y && local_pointer_y < button_y + button_height)
    {
        hovered = i;
        break;
    }
}

if (hovered >= 0 && pointer_moved && !up && !down)
    selection = hovered;

var clicked = hovered >= 0 && mouse_check_button_pressed(mb_left);
if (clicked)
    selection = hovered;

if (selection != previous_selection)
    audio_play_sound(smp_agb_se000_000, 0, false);

if ((confirm || clicked) && intro == 1)
{
    audio_play_sound(smp_agb_se001_000, 0, false);
    destination = destinations[selection];
}

previous_pointer_x = pointer_x;
previous_pointer_y = pointer_y;
