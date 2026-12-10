// fundido -----------------
if(global.fade_dir == 0)
{
	global.fade_dir = 1; // empieza a oscurecer
	
	o_player.move = 0;
	o_player.dir_mov = -1;
	o_player.speed_mov = 0;
	
	alarm[0] = 50;
	audio_play_sound(snd_steps, 1, false);
}
