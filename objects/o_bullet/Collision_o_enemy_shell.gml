if(other.stunned == 0)
{
	instance_create_depth(x,y,other.depth-300,o_spark_taser);
	audio_play_sound(snd_taser_enemy, 1, false);
	other.alarm[2] = other.stun_time;
}

other.stunned = 1;