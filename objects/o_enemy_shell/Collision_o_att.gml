if(invi == 0 and other.dmg != 0)
{
	if(stunned)
	{
		hp -= other.dmg;
		invi = invi_max;
		move = 0;
	
		dir_mov = point_direction(other.x,other.y,x,y);
		is_hit = 1;
		alarm[1] = hit_time;
		alarm[0] = -1;
		
		instance_create_depth(x,y,depth-300,o_blood_acid);
		audio_play_sound(snd_machete_flesh, 1, false);
	}
	
}