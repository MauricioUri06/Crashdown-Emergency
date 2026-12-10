if(fin == 1) exit;

// cambiar de imagen -----------------
if(cambio == 1)
{
	// cuando ya esta todo negro, cambia la imagen y aclara
	if(global.fade >= 1)
	{
		imagen += 1;
		contador = 0;
		cambio = 0;
		global.fade_dir = -1;
	}
	exit;
}

// el texto solo avanza con la imagen clara
if(global.fade > 0) exit;

if(keyboard_check_pressed(ord("E")) or keyboard_check_pressed(vk_space) or keyboard_check_pressed(vk_enter))
{
	// terminar -----------------
	if(actual >= array_length(texto) - 1)
	{
		fin = 1;
		global.fade_dir = 1; // oscurece y o_game_start pasa al Lobby
		o_game_start.alarm[0] = 50;
		exit;
	}
	
	actual += 1;
	contador += 1;
	
	if(contador >= cantidad[imagen] and imagen < 2)
	{
		cambio = 1;
		global.fade_dir = 1; // oscurece
	}
}
