event_inherited();

if(move)
{
	move_contact_solid(dir_mov,speed_max);
	
	switch(dir_mov)
	{
		case 0:
			sprite_index = s_shell_right;
			if(stunned)
			{
				sprite_index = s_shell_weak_right;
			}
			
			image_xscale = 1;
		break;
		
		case 90:
			sprite_index = s_shell_up;
			
			if(stunned)
			{
				sprite_index = s_shell_weak_up;
			}
			
		break;
		
		case 180:
			sprite_index = s_shell_right;
			if(stunned)
			{
				sprite_index = s_shell_weak_right;
			}
			
			image_xscale = -1;
		break;
		
		case 270:
			sprite_index = s_shell_down;
			
			if(stunned)
			{
				sprite_index = s_shell_weak_down;
			}
		break;
	}
	mask_index = s_alien_mask;
}
else
{
	image_index = 0;
	if(is_hit)
	{
		move_contact_solid(dir_mov,speed_max);
	}
}

depth = -(y+20);