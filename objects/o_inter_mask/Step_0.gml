//tecla E ----------------------
show_key = 0;
obj = instance_place(x,y,o_interactive);
if(obj != noone)
{
	if(obj.object_index == o_door_simple or obj.object_index == o_door_survivors or obj.object_index == o_wall_sign or obj.object_index == o_tablet or obj.object_index == o_decoder_panel)
	{
		show_key = 1;
	}
}

if(active)
{
	if(keyboard_check_pressed(ord("E")))
	{
		o_player.interact = 1;
		obj = instance_place(x,y,o_interactive);
		if(obj != noone)
		{
			with(obj)
			{
				event_perform(ev_other,ev_user0);
			}
			active = 0;
			alarm[0] = cooldown;
		}
	}
}
