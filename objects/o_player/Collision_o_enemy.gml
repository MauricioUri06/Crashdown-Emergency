if(invi == 0 and other.dmg != 0 and other.dying == 0)
{
	hp -= other.dmg;
	invi = invi_max;
	
	move = 0;
	att = 0;
	
	dir_mov = point_direction(other.x,other.y,x,y);
	speed_mov = 7;
	alarm[2] = 15;
	
	instance_create_depth(x,y,depth-300,o_blood_red);
	audio_play_sound(snd_player_hurt, 1, false);
	
}