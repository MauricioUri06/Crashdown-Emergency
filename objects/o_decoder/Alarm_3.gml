/// @description Cerrar

sprite_delete(s_screen);
ds_list_destroy(list_x);
ds_list_destroy(list_y);
ds_list_destroy(list_color);

instance_activate_all();

// musica -----------------
audio_stop_sound(snd_music_decoder);
audio_resume_sound(snd_ambient);

if(state == "win")
{
	ds_list_add(global.list_used, panel);
	with(panel)
	{
		event_perform(ev_other, ev_user1);
	}
}
else
{
	panel.image_index = 0;
}

o_player.move = 1;
o_inter_mask.alarm[0] = o_inter_mask.cooldown;
instance_destroy();
