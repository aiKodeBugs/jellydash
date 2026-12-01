// Controls
var left_key = keyboard_check(ord("A"));
var right_key = keyboard_check(ord("D"));
var jump_key = keyboard_check_pressed(vk_space);
var shift_key = keyboard_check_pressed(vk_shift);

var xmove = (right_key - left_key) * hspd;

vspd += grav;

var one_way = instance_place(x, y + vspd, onewayobj);
var on_oneway = false;
var ow = instance_place(x, y + 1, onewayobj);
if (ow != noone && bbox_bottom <= ow.bbox_top + 1) {
    on_oneway = true;
}

var grounded = place_meeting(x, y + 1, solidobj) || on_oneway;

// Jump 
if(jump_key && grounded){
	vspd = jump_speed;
	audio_play_sound(jumpsnd, 10, false);
	image_index = 0;
	jumping = true;
	sprite_index = player_jump;
} 

// One-Way Collision
if (vspd > 0) {
    if (one_way != noone && bbox_bottom <= one_way.bbox_top + max(1, vspd)) {
        while (!place_meeting(x, y + 1, onewayobj) && y < room_height) {
            y += 1;
        }
        if (jumping) {
            jumping = false;
            sprite_index = player_land;
            image_index = 0;
        }
        vspd = 0;
    }
}

// Horizontal Collision
if (place_meeting(x + xmove, y, solidobj)) {
	while (!place_meeting(x + sign(xmove), y, solidobj)) {
        x += sign(xmove);
    }
    xmove = 0;
}
else {
	x += xmove;
}

// Vertical Collision
if (place_meeting(x, y + vspd, solidobj)) {
    while (!place_meeting(x, y + sign(vspd), solidobj)) {
        y += sign(vspd);
    }
	if (vspd > 0 && jumping){
		jumping = false;
        sprite_index = player_land;
        image_index = 0;
	}
    vspd = 0;
}
else {
	y += vspd;
}

// Shift
if(shift_key){
	audio_play_sound(shiftsnd, 5, false);
	instance_create_layer(x, y, "PlayerInstance", shiftplayerobj);
	instance_destroy();
}

// Death
if(y > room_height) {
	audio_play_sound(deathsnd, 10, false);
	instance_create_layer(x, y, "PlayerInstance", playerdeathobj);
	instance_destroy();
	room_restart();
}

// Sprites
if(!shifting){
	if (xmove != 0) {
	    image_xscale = sign(xmove) * abs(image_xscale);
	}

	if (!grounded) {
	    if (vspd < 0) {
	        if (sprite_index != player_jump) {
	            sprite_index = player_jump;
	            image_index = 0;
	        }
	    } else if (sprite_index == player_jump) {
	        image_index = image_number - 1;
	    }
	} else if (sprite_index != player_land) {
	    if (xmove != 0) {
	        sprite_index = player_walk;
	    } else {
	        sprite_index = player_idle;
	    }
	}
}