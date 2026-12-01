var target = noone;
if (instance_exists(playerobj)) {
    target = playerobj;
} else if (instance_exists(shiftplayerobj)) {
    target = shiftplayerobj;
}

if (target != noone) {
    var cmove = 0.15;
    x = lerp(x, target.x, cmove);
    y = lerp(y, target.y, cmove);

    var vx = clamp(x - cam_w * 0.5, 0, max(0, room_width - cam_w));
    var vy = clamp(y - cam_h * 0.5, 0, max(0, room_height - cam_h));
    camera_set_view_pos(cam, vx, vy);
}