if(charge)
{
	sprite_index = s_battery_full;
}
else if(gun_charge)
{
	sprite_index = s_battery_half;
}
else
{
	sprite_index = s_battery_off;
}

draw_self();