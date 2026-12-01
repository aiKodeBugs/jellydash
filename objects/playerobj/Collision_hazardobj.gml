audio_play_sound(deathsnd, 10, false);
instance_create_layer(x, y, "PlayerInstance", playerdeathobj);
instance_destroy();