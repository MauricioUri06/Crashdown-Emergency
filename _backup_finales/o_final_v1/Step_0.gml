// salir -----------------
if(listo and keyboard_check_pressed(vk_anykey))
{
	game_end();
}

// fundido -----------------
if(global.fade_dir == -1)
{
	global.fade -= 0.02;
	
	if(global.fade <= 0)
	{
		global.fade = 0;
		global.fade_dir = 0;
	}
}
