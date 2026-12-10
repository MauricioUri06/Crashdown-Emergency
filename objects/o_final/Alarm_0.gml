/// @description Aclarar / Listo

if(oscuro)
{
	oscuro = 0;
	global.fade_dir = -1; // empieza a aclarar
	audio_play_sound(snd_music_final, 0, true);
	alarm[0] = 300;
}
else
{
	listo = 1;
}
