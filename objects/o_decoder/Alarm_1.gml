/// @description Mover

if(state != "move") exit;

dir = next_dir;

var nx = head_x;
var ny = head_y;
switch(dir)
{
	case 0:
		nx += 1;
	break;
	
	case 90:
		ny -= 1;
	break;
	
	case 180:
		nx -= 1;
	break;
	
	case 270:
		ny += 1;
	break;
}

// choques -----------------
var crash = 0;
var c = 1;

if(nx < 0 or nx >= cols or ny < 0 or ny >= rows)
{
	crash = 1; // se salio de la pantalla
}
else
{
	c = grid[nx][ny];
	if(visited[nx][ny]) crash = 1;
}

if(c == 1) crash = 1;
if(c == 7 and color != "red") crash = 1;
if(c == 8 and color != "blue") crash = 1;
if(c == 9 and color != "yellow") crash = 1;

if(crash)
{
	state = "fail";
	alarm[2] = 60;
	audio_play_sound(snd_decoder_fail, 1, false);
	exit;
}

head_x = nx;
head_y = ny;
visited[nx][ny] = 1;

// orbes -----------------
var new_color = color;
if(c == 4) new_color = "red";
if(c == 5) new_color = "blue";
if(c == 6) new_color = "yellow";

if(new_color != color)
{
	color = new_color;
	audio_play_sound(snd_decoder_color, 1, false);
}

ds_list_add(list_x, head_x);
ds_list_add(list_y, head_y);
ds_list_add(list_color, color);

// conector final -----------------
if(c == 3)
{
	state = "win";
	alarm[3] = 90;
	audio_play_sound(snd_decoder_win, 1, false);
	exit;
}

alarm[1] = move_time;
