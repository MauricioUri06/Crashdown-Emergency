if(o_player.weapon == "sword")
{
	weapon_frame = 1;
}
else if(o_player.weapon == "pistol")
{
	weapon_frame = 2;
}
else
{
	weapon_frame = 0;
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
