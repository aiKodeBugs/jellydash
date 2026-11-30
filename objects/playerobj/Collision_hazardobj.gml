instance_create_layer(x, y, "Instances", playerdeathobj);
sprite_index = death_playerspr;
instance_destroy();


if(!instance_exists(playerdeathobj)){
	room_restart();
}