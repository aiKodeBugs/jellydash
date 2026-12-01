if (keyboard_check_pressed(ord("R"))) {
    room_goto(Room1);
} else if (keyboard_check_pressed(vk_enter)) {
    room_goto(rm_start);
}