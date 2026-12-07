if(s_screen == -1)
{
	var cx = camera_get_view_x(view_camera[0]);
	var cy = camera_get_view_y(view_camera[0]);
	with(o_player)
	{
		draw_sprite(s_shadow,0,x-cx,y-cy+45);
		draw_sprite_ext(sprite_index,image_index,x-cx,y-cy,image_xscale,image_yscale,0,c_white,1);
	}
}