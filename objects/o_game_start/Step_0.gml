if(keyboard_check_pressed(vk_escape))
{
	game_end();
}

// menu -----------------
if(room == Room_menu)
{
	if(keyboard_check_released(vk_anykey) and global.fade_dir == 0 and !instance_exists(o_cinematica))
	{
		global.fade_dir = 1; // empieza a oscurecer
		alarm[0] = 50;
	}
	
	// fundido -----------------
	if(global.fade_dir == 1)
	{
		if(global.fade < 1)
		{
			global.fade += 0.02;
		}
	}
	else if(global.fade_dir == -1)
	{
		global.fade -= 0.02;
		
		if(global.fade <= 0)
		{
			global.fade = 0;
			global.fade_dir = 0;
		}
	}
}
