// imagen -----------------
switch(imagen)
{
	case 0: draw_sprite_stretched(cinematica_1,0,0,0,1550,870); break;
	case 1: draw_sprite_stretched(cinematica_2,0,0,0,1550,870); break;
	case 2: draw_sprite_stretched(cinematica_3,0,0,0,1550,870); break;
}

// texto -----------------
// solo aparece cuando la imagen ya esta clara
if(global.fade == 0 and cambio == 0 and fin == 0)
{
	draw_sprite(s_text_back,0,400,600);
	
	draw_set_font(font_text);
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	
	draw_text_ext(450,640,texto[actual],-1,650);
	
	draw_sprite(s_key_e,0,1110,800);
}
