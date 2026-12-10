if(sword_hit == other.id) exit;
sword_hit = other.id;

instance_create_depth(x+48,y+48,depth-300,o_spark_battery);
audio_play_sound(snd_battery_hit, 1, false);

if(charge == 1 and o_player.has_charge == 0)
{
	o_player.has_charge = 1;
	charge = 0;
	audio_play_sound(snd_battery_discharge, 1, false);
}
else if(o_player.has_charge == 1 and charge == 0)
{
	o_player.has_charge = 0;
	charge = 1;
	audio_play_sound(snd_battery_charge, 1, false);
}