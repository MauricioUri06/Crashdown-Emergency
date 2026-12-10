draw_sprite(s_shadow,0,x,y+45);

draw_self();

//tecla E ----------------------
if(o_inter_mask.show_key and move)
{
	draw_sprite(s_key_e,0,x,y-105);
}