function c_player_input(){
	if(keyboard_check(ord("D")) and !keyboard_check(ord("A")))
	{
		if(keyboard_check(ord("W")) and !keyboard_check(ord("S")))
		{
			dir_mov = 45;
		}
		else
		{
			if(keyboard_check(ord("S")) and !keyboard_check(ord("W")))
			{
				dir_mov = 315;
			}
			else
			{
				dir_mov = 0;
			}
		}
	}
	
	if(keyboard_check(ord("A")) and !keyboard_check(ord("D")))
	{
		if(keyboard_check(ord("W")) and !keyboard_check(ord("S")))
		{
			dir_mov = 135;
		}
		else
		{
			if(keyboard_check(ord("S")) and !keyboard_check(ord("W")))
			{
				dir_mov = 225;
			}
			else
			{
				dir_mov = 180;
			}
		}
	}
	
	if(keyboard_check(ord("W")) and !keyboard_check(ord("S")))
	{
		if(keyboard_check(ord("D")) and !keyboard_check(ord("A")))
		{
			dir_mov = 45;
		}
		else
		{
			if(keyboard_check(ord("A")) and !keyboard_check(ord("D")))
			{
				dir_mov = 135;
			}
			else
			{
				dir_mov = 90;
			}
		}
	}

	if(keyboard_check(ord("S")) and !keyboard_check(ord("W")))
	{
		if(keyboard_check(ord("D")) and !keyboard_check(ord("A")))
		{
			dir_mov = 315;
		}
		else
		{
			if(keyboard_check(ord("A")) and !keyboard_check(ord("D")))
			{
				dir_mov = 225;
			}
			else
			{
				dir_mov = 270;
			}
		}
	}
}