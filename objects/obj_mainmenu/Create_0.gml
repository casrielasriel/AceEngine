labels = ["MAKE", "PLAY", "SHARE"];
destinations = [room_casemaker, room_caseselect, room_sharecase];
menu_music = audio_play_sound(mus_menu, 1, true);
selection = 0;
button_left = 54;
button_top = 96;
button_width = 148;
button_height = 30;
button_spacing = 32;

hovered = -1;
previous_pointer_x = device_mouse_x_to_gui(0);
previous_pointer_y = device_mouse_y_to_gui(0);
intro = 0;
transition = 0;
destination = noone;
