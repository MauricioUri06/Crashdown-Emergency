if(s_screen == -1) exit;

//Input ----
var key_dir = -1;
if(keyboard_check_pressed(ord("D"))) key_dir = 0;
if(keyboard_check_pressed(ord("W"))) key_dir = 90;
if(keyboard_check_pressed(ord("A"))) key_dir = 180;
if(keyboard_check_pressed(ord("S"))) key_dir = 270;

if(key_dir != -1)
{
	if(state == "ready")
	{
		// la linea arranca con la primera tecla
		dir = key_dir;
		next_dir = key_dir;
		state = "move";
		alarm[1] = move_time;
		audio_play_sound(snd_decoder_turn, 1, false);
	}
	else if(state == "move")
	{
		// no puede regresar sobre si misma
		if(key_dir != dir and abs(key_dir - dir) != 180 and key_dir != next_dir)
		{
			next_dir = key_dir;
			audio_play_sound(snd_decoder_turn, 1, false);
		}
	}
}

// salir -----------------
if(keyboard_check_pressed(vk_escape))
{
	if(state != "win" and state != "exit")
	{
		state = "exit";
		alarm[3] = 1;
	}
}
