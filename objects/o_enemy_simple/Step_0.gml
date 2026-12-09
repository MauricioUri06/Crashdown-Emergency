event_inherited();

if(move)
{
	move_contact_solid(dir_mov,speed_max);
	
	switch(dir_mov)
	{
		case 0:
			sprite_index = s_alien_right;
			if(stunned)
			{
				sprite_index = s_alien_stun_right;
			}
			
			image_xscale = 1;
		break;
		
		case 90:
			sprite_index = s_alien_up;
			
			if(stunned)
			{
				sprite_index = s_alien_stun_up;
			}
			
		break;
		
		case 180:
			sprite_index = s_alien_right;
			if(stunned)
			{
				sprite_index = s_alien_stun_right;
			}
			
			image_xscale = -1;
		break;
		
		case 270:
			sprite_index = s_alien_down;
			
			if(stunned)
			{
				sprite_index = s_alien_stun_down;
			}
		break;
	}
	mask_index = s_alien_mask;
}
else
{
	if(is_hit)
	{
		move_contact_solid(dir_mov,speed_max);
	}
	
	// aturdido: animacion de rayos -------
	if(stunned)
	{
		if(sprite_index == s_alien_right)
		{
			sprite_index = s_alien_stun_right;
		}
		if(sprite_index == s_alien_up)
		{
			sprite_index = s_alien_stun_up;
		}
		if(sprite_index == s_alien_down)
		{
			sprite_index = s_alien_stun_down;
		}
	}
	else
	{
		image_index = 0;
	}
}

depth = -(y+20);
