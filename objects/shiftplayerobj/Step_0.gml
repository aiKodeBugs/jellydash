// Controls
var left_key = keyboard_check(ord("A"));
var right_key = keyboard_check(ord("D"));
var dash_key = keyboard_check_pressed(vk_space);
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

if(dash_cd_timer > 0){
	dash_cd_timer--;	
}
 
// Dash
if(dash_key && !dashing && dash_cd_timer <= 0){
	dashing = true;
	audio_play_sound(dashsnd, 10, false);
	dash_timer = dash_dur;
	dash_cd_timer = dash_cd;
	vspd = 0;
	sprite_index = player_dash;
	image_index = 0;
}

if(dashing){
	var dash_dir = sign(image_xscale);
	if(dash_dir == 0){
		dash_dir = 1;
	}
	var xdash = dash_dir * dash_speed;
	
	if(place_meeting(x + xdash, y, solidobj) || place_meeting(x + xdash, y, solidshiftobj)){
		while (!place_meeting(x + sign(xdash), y, solidobj) && !place_meeting(x + sign(xdash), y, solidshiftobj)) {
			x += sign(xdash);
		}
		sprite_index = player_idle;
		dashing = false;
	} else {
		x += xdash;
	}
	dash_timer--
	if (dash_timer <= 0){
		sprite_index = player_idle;
		dashing = false;	
	}
} else {
	
	// Handling getting into the Shift Blocks
	if (place_meeting(x, y, solidshiftobj) || place_meeting(x, y, solidobj)) {
		var max_push = 32;
		var pushed = false;
		
		for(var dist = 1; dist <= max_push && !pushed; dist++){
			var dirs_x = [-dist, dist, 0, 0];
        var dirs_y = [0, 0, -dist, dist];

	        for (var i = 0; i < 4; i++) {
	            var test_x = x + dirs_x[i];
	            var test_y = y + dirs_y[i];

	            if (!place_meeting(test_x, test_y, solidshiftobj) && !place_meeting(test_x, test_y, solidobj)) {
	                x = test_x;
	                y = test_y;
	                pushed = true;
	                break;
				}
			}
		}
	}
	
	// One-Way Collision
	if (vspd > 0) {
	    if (one_way != noone && bbox_bottom <= one_way.bbox_top + max(1, vspd)) {
	        while (!place_meeting(x, y + 1, onewayobj) && y < room_height) {
	            y += 1;
	        }
			vspd = 0;
	    }
	}

	// Horizontal Collision
	if (place_meeting(x + xmove, y, solidobj) || place_meeting(x + xmove, y, solidshiftobj)) {
		while (!place_meeting(x + sign(xmove), y, solidobj) && !place_meeting(x + sign(xmove), y, solidshiftobj)) {
	        x += sign(xmove);
	    }
	    xmove = 0;
	}
	else {
		x += xmove;
	}

	// Vertical Collision
	if (place_meeting(x, y + vspd, solidobj) || place_meeting(x, y + vspd, solidshiftobj)) {
	    while (!place_meeting(x, y + sign(vspd), solidobj) && !place_meeting(x, y + sign(vspd), solidshiftobj)) {
	        y += sign(vspd);
	    }
	    vspd = 0;
	}
	else {
		y += vspd;
	}
	
	// Sprites
	if(!shifting){
		if (xmove != 0) {
		    image_xscale = sign(xmove) * abs(image_xscale);
		}
	}
}

// Shift
if(shift_key){
	audio_play_sound(shiftsnd, 5, false);
	instance_create_layer(x, y, "PlayerInstance", playerobj);
	instance_destroy();
	
}

// Death
if(y > room_height) {
	audio_play_sound(deathsnd, 10, false);
	instance_create_layer(x, y, "PlayerInstance", deathshiftobj);
	instance_destroy();
	room_restart();
}
