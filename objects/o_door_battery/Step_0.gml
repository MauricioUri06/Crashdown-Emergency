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
	}
}
else
{
	if(open)
	{
		image_speed = -1;
		open = 0;
	}
}
