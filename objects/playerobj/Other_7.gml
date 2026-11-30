
// Stop landing animation
if sprite_index == player_land {
	jumping = false;
}

// Player ready to land
if sprite_index == player_jump {
	image_index = image_number - 1;	
}