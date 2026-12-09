// hud -----------------
var hx = 16;
var hy = 16;
draw_sprite(s_hud, 0, hx, hy);

if(o_player.hp > 0)
{
	draw_sprite_part(s_hud_hp, 0, 0, 0, 230 * (o_player.hp / o_player.hp_max), 18, hx + 188, hy + 18);
}

draw_sprite(s_hud_weapon, weapon_frame, hx + 14, hy + 18);   // 0 nada, 1 machete, 2 taser
draw_sprite(s_hud_battery, o_player.has_charge, hx + 166, hy + 54);
for(var i = 0; i < 3; i++)
{
	draw_sprite(s_hud_taser, (i < o_player.taser_charges), hx + 282 + i * 44, hy + 56);
}

// fundido -----------------
if(global.fade > 0)
{
	draw_set_alpha(global.fade);
	draw_set_color(c_black);
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), 0);
	draw_set_alpha(1);
	draw_set_color(c_white);
}
