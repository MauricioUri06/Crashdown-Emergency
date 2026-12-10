if(s_screen == -1) exit;

var gw = display_get_gui_width();
var gh = display_get_gui_height();

// fondo: la captura oscurecida -----------------
draw_sprite_stretched(s_screen, 0, 0, 0, gw, gh);
draw_set_alpha(0.75);
draw_set_color(c_black);
draw_rectangle(0, 0, gw, gh, 0);
draw_set_alpha(1);

// pantalla -----------------
var sx = (gw - 912) / 2;
var sy = (gh - 680) / 2;
var gx = sx + 48;
var gy = sy + 104;

for(var j = 0; j < rows; j++)
{
	for(var i = 0; i < cols; i++)
	{
		draw_sprite(s_decoder_tiles, grid[i][j], gx + i * cell, gy + j * cell);
	}
}

draw_sprite(s_decoder_screen, 0, sx, sy);

// linea -----------------
for(var k = 1; k < ds_list_size(list_x); k++)
{
	var x1 = gx + ds_list_find_value(list_x, k-1) * cell + 24;
	var y1 = gy + ds_list_find_value(list_y, k-1) * cell + 24;
	var x2 = gx + ds_list_find_value(list_x, k) * cell + 24;
	var y2 = gy + ds_list_find_value(list_y, k) * cell + 24;
	
	var col = c_white;
	switch(ds_list_find_value(list_color, k))
	{
		case "red": col = make_color_rgb(255, 90, 74); break;
		case "blue": col = make_color_rgb(63, 143, 255); break;
		case "yellow": col = make_color_rgb(255, 187, 85); break;
	}
	if(state == "fail") col = c_red;
	if(state == "win") col = make_color_rgb(125, 255, 138);
	
	draw_set_color(col);
	
	// brillo
	draw_set_alpha(0.3);
	draw_line_width(x1, y1, x2, y2, 22);
	draw_rectangle(x2 - 11, y2 - 11, x2 + 11, y2 + 11, 0);
	draw_set_alpha(1);
	
	// linea
	draw_line_width(x1, y1, x2, y2, 10);
	draw_rectangle(x1 - 5, y1 - 5, x1 + 5, y1 + 5, 0);
	draw_rectangle(x2 - 5, y2 - 5, x2 + 5, y2 + 5, 0);
}

// cabeza de la linea -----------------
var hx = gx + head_x * cell + 24;
var hy = gy + head_y * cell + 24;
draw_set_color(c_white);
if(state == "fail") draw_set_color(c_red);
draw_rectangle(hx - 10, hy - 10, hx + 10, hy + 10, 0);

// textos -----------------
draw_set_font(font_text);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(255, 226, 160));
draw_text(sx + 230, sy + 50, "DECODIFICANDO  NIVEL " + string(level) + "/4");

var msg = "";
if(state == "ready") msg = "Presiona WASD para empezar";
if(state == "fail") msg = "ERROR: reiniciando...";
if(state == "win") msg = "ACCESO CONCEDIDO";

draw_set_halign(fa_right);
if(state == "fail") draw_set_color(c_red);
if(state == "win") draw_set_color(make_color_rgb(125, 255, 138));
draw_text(sx + 830, sy + 50, msg);

draw_set_halign(fa_left);
draw_set_color(c_white);
draw_text(sx + 40, sy + 700, "WASD: girar la linea     ESC: salir");

draw_set_valign(fa_top);
