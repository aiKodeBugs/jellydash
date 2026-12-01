if (!triggered && (place_meeting(x, y, playerobj) || place_meeting(x, y, shiftplayerobj))) {
    triggered = true;
	audio_play_sound(goalsnd, 15, false);
    if (room_exists(room_next(room))) {
        room_goto_next();
    }
}