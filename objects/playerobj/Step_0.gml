// Controls
var left_key = keyboard_check(ord("A"));
var right_key = keyboard_check(ord("D"));
var jump_key = keyboard_check_pressed(vk_space);

var xmove = (right_key - left_key) * hspd;

vspd += grav;


// Jump 
if(jump_key && (place_meeting(x, y + 1, solidobj))){
	vspd = jump_speed;
	image_index = 0;
	jumping = true;
	sprite_index = player_jump;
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
    vspd = 0;
}
else {
	y += vspd;
}

// Death
if(y > room_height) {
	instance_create_layer(x, y, "Instances", playerdeathobj);
	instance_destroy();
	room_restart();
}

// Sprites
if(xmove != 0){
	sprite_index = player_walk;
	image_xscale = sign(xmove) * abs(image_xscale);
}

if(xmove = 0 && !jumping){
	sprite_index = player_idle;
}

if(jumping){
	sprite_index = player_land;
}



