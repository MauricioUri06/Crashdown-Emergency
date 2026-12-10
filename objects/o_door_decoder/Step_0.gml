var count = 0;
with(o_decoder_panel)
{
	if(target_id == other.door_id and solved) count += 1;
}

if(count >= charge_target)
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
