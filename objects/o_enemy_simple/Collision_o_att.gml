if(other.object_index == o_bullet)
{
	// el taser solo lo aturde
	if(stunned == 0)
	{
		instance_create_depth(x,y,depth-300,o_spark_taser);
		audio_play_sound(snd_taser_enemy, 1, false);
	}
	
	stunned = 1;
	move = 0;
	is_hit = 0;
	alarm[0] = stun_time;
	alarm[1] = -1;
	alarm[2] = stun_time;
}
else if(invi == 0 and other.dmg != 0)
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
