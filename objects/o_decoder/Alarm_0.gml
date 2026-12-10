/// @description Cargar nivel

// captura de pantalla para el fondo -----------------
s_screen = sprite_create_from_surface(application_surface, 0, 0, surface_get_width(application_surface), surface_get_height(application_surface), 0, 0, 0, 0);
instance_deactivate_all(1);

// room del nivel -----------------
switch(level)
{
	case 1:
		level_room = Room_decoder_1;
		move_time = 20;
	break;
	
	case 2:
		level_room = Room_decoder_2;
		move_time = 20;
	break;
	
	case 3:
		level_room = Room_decoder_3;
		move_time = 20;
	break;
	
	case 4:
		level_room = Room_decoder_4;
		move_time = 20;
	break;
}

// grilla vacia (0 = piso) -----------------
for(var j = 0; j < rows; j++)
{
	for(var i = 0; i < cols; i++)
	{
		grid[i][j] = 0;
	}
}

// leer los o_dec_cell que pusiste en el room -----------------
// el frame (Image Index) de cada uno dice que es:
// 1 pared, 2 inicio, 3 conector final
// 4 orbe rojo, 5 orbe azul, 6 orbe amarillo
// 7 compuerta roja, 8 compuerta azul, 9 compuerta amarilla
var info = room_get_info(level_room, false, true, false, false, false);
var list = info.instances;

for(var k = 0; k < array_length(list); k++)
{
	var cx = floor(list[k].x / cell);
	var cy = floor(list[k].y / cell);
	
	if(cx >= 0 and cx < cols and cy >= 0 and cy < rows)
	{
		grid[cx][cy] = floor(list[k].image_index);
	}
}

event_perform(ev_other, ev_user0); // reiniciar la linea
