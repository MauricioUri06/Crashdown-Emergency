/// @description Check Direction

x_distance = abs(o_player.x - x);
y_distance = abs(o_player.y - y);
distance = distance_to_object(o_player);

if(distance > range_view)
{
	// el jugador esta lejos: espera
	move = 0;
	alarm[0] = wait_time;
}
else
{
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
	alarm[1] = 15;
	
	// rugido (no siempre)
	if(irandom(5) == 0)
	{
		audio_play_sound(snd_shell_roar, 1, false);
	}
}
