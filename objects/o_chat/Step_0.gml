
if(s_screen == -1) exit;

if(keyboard_check_pressed(ord("E")))
{
	if(!ds_queue_empty(global.list_chat))
	{
		chat = ds_queue_head(global.list_chat);
		ds_queue_dequeue(global.list_chat);
	}
	else
	{
		sprite_delete(s_screen);
		instance_activate_all();
		instance_destroy();
		o_player.get = noone;
		o_player.move = 1;
		o_player.visible = 1;
		o_inter_mask.alarm[0] = o_inter_mask.cooldown;
	}
}
