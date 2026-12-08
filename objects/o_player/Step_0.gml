
//movimiento
if(move)
{
	c_player_input();
	
	if(has_sword)
	{
		if(keyboard_check_pressed(ord("1")))
		{
			c_change_weapon("sword");
		}
	}
	if(has_pistol)
	{
		if(keyboard_check_pressed(ord("2")))
		{
			c_change_weapon("pistol");
		}
	}
	
	//ataque --------------------------------------
	if(mouse_check_button(mb_left) and weapon == "sword")
	{
		dir_mov = -1;
		
		att = 1;
		move = 0;
		
		c_att();
	}
	else if(mouse_check_button_pressed(mb_right) and weapon == "pistol")
	{
		if(taser_charges <=3 and taser_charges > 0)
		{
			taser_charges -= 1
			alarm[0] = 90;
			dir_mov = -1;
		
			att = 1;
			move = 0;
		
			c_att();
		}
		
	}
	
	if(dir_mov != -1)
	{
		if(speed_mov < speed_max)
		{
			speed_mov += accel;
			speed_mov_d = ceil(speed_mov * 0.75);
		}
	}
	else
	{
		speed_mov = 0;
		speed_mov_d = 0;
	}
}

//pistola -----------------------------


if(att and weapon == "pistol")
{
	//orientacion hacia la reticula
	if(instance_exists(o_reticle))
	{
		dir = point_direction(x, y, o_reticle.x, o_reticle.y);
		
		if(dir < 45 or dir >= 315)
		{
			ori = 0;
		}
		else if(dir < 135)
		{
			ori = 90;
		}
		else if(dir < 225)
		{
			ori = 180;
		}
		else
		{
			ori = 270;
		}
	}
	
	if(mouse_check_button_pressed(mb_left))
	{
		image_index = 0;
		image_speed = 1;
		obj = instance_create_layer(x, y, "Instances", o_bullet);
		obj.direction = point_direction(x, y, o_reticle.x, o_reticle.y);
		obj.image_angle = obj.direction;
	}
	
	if(mouse_check_button_released(mb_right))
	{
		att = 0;
		move = 1;
		image_speed = 1;
	}
}

//desplazamiento

c_desplazamiento();

//RESET ------------------------

if(move) dir_mov = -1;

//ORIENTACION-----------------------------

var img = image_index; //se guarda para la pose de "encontraste"

switch(ori)
{
	case 0:
		if(speed_mov == 0)
		{
			if(att)
			{
				sprite_index = s_att_right;
			}
			else if(interact)
			{
				sprite_index = s_use_right;
			}
			else
			{
				sprite_index = s_stand_right;
			}
		}
		else
		{
			sprite_index = s_walk_right;
		}
		image_xscale = 1;
		
		o_inter_mask.x = x + 36;
		o_inter_mask.y = y + 16;
	break;
	
	case 90:
		if(speed_mov == 0)
		{
			if(att)
			{
				sprite_index = s_att_up;
			}
			else if(interact)
			{
				sprite_index = s_use_up;
			}
			else
			{
				sprite_index = s_stand_up;
			}
		}
		else
		{
			sprite_index = s_walk_up;
		}
		image_xscale = 1;
		
		o_inter_mask.x = x;
		o_inter_mask.y = y - 40;
	break;
	
	case 180:
		if(speed_mov == 0)
		{
			if(att)
			{
				sprite_index = s_att_right;
			}
			else if(interact)
			{
				sprite_index = s_use_right;
			}
			else
			{
				sprite_index = s_stand_right;
			}
		}
		else
		{
			sprite_index = s_walk_right;
		}
		image_xscale = -1;
		
		o_inter_mask.x = x - 36;
		o_inter_mask.y = y + 16;
	break;
	
	case 270:
		if(speed_mov == 0)
		{
			if(att)
			{
				sprite_index = s_att_down;
			}
			else if(interact)
			{
				sprite_index = s_use_down;
			}
			else
			{
				sprite_index = s_stand_down;
			}
		}
		else
		{
			sprite_index = s_walk_down;
		}
		image_xscale = 1;
		
		o_inter_mask.x = x;
		o_inter_mask.y = y + 70;
	break;
}

//pose de "encontraste" -------------
if(get != noone)
{
	sprite_index = get;
	image_index = img;
}

o_inter_mask.image_angle = ori;

mask_index = s_player_mask;


//Control ----------------------
if(invi > 0)
{
	invi -= 1;
	image_alpha = 0.75;
}
else
{
	image_alpha = 1;
}

depth = - (y+20);