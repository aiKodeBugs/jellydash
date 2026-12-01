cam = view_camera[0];
cam_w = 320;
cam_h = 180;
camera_set_view_size(cam, cam_w, cam_h);

var target = instance_exists(playerobj) ? playerobj : (instance_exists(shiftplayerobj) ? shiftplayerobj : noone);
if (target != noone) {
    x = target.x;
    y = target.y;
    var vx = clamp(x - cam_w * 0.5, 0, max(0, room_width - cam_w));
    var vy = clamp(y - cam_h * 0.5, 0, max(0, room_height - cam_h));
    camera_set_view_pos(cam, vx, vy);
}