/// @description Check Direction

x_distance = abs(o_player.x - x);
y_distance = abs(o_player.y - y);
distance = distance_to_object(o_player);

if(stunned == 1 or dying == 1 or distance > range_view)
{
	// aturdido, muriendo o el jugador esta lejos: espera
	move = 0;
	alarm[0] = wait_time;
}
else if(distance <= range)
{
	// llego al rango: se queda quieto y dispara -------
	move = 0;
	
	// mira hacia el jugador
	if(x_distance >= y_distance)
	{
		sprite_index = s_alien_right;
		if(o_player.x >= x)
		{
			image_xscale = 1;
		}
		else
		{
			image_xscale = -1;
		}
	}
	else
	{
		image_xscale = 1;
		if(o_player.y >= y)
		{
			sprite_index = s_alien_down;
		}
		else
		{
			sprite_index = s_alien_up;
		}
	}
	
	obj = instance_create_layer(x, y, "Instances", o_alien_spit);
	obj.direction = point_direction(x, y, o_player.x, o_player.y);
	obj.image_angle = obj.direction;
	
	// rugido (no siempre)
	if(irandom(2) == 0)
	{
		audio_play_sound(snd_alien_roar, 1, false);
	}
	
	alarm[0] = irandom_range(shoot_time_min, shoot_time_max);
}
else
{
	// se acerca al jugador -------
	if(x_distance >= y_distance)
	{
		if(o_player.x >= x)
		{
			dir_mov = 0;
		}
		else
		{
			dir_mov = 180;
		}
	}
	else
	{
		if(o_player.y >= y)
		{
			dir_mov = 270;
		}
		else
		{
			dir_mov = 90;
		}
	}
	
	move = 1;
	alarm[1] = 10;
}
