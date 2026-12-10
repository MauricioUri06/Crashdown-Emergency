var charged = 0;
with(o_battery)
{
	if(battery_id == other.door_id)
	{
		charged = charge;
	} 
}

if(charged)
{
	if(!open)
	{
		image_speed = 1;
		open = 1;
		audio_play_sound(snd_door, 1, false);
	}
}
else
{
	if(open)
	{
		image_speed = -1;
		open = 0;
		audio_play_sound(snd_door, 1, false);
	}
}
