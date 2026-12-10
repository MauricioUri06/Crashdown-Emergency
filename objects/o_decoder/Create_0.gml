// minijuego del decodificador -----------------
panel = noone;
level = 1;
s_screen = -1;

cell = 48;
cols = 17;
rows = 11;

state = "ready"; // ready, move, fail, win, exit
move_time = 8;

// linea -----------------
list_x = ds_list_create();
list_y = ds_list_create();
list_color = ds_list_create();

// musica -----------------
audio_pause_sound(snd_ambient);
audio_play_sound(snd_music_decoder, 1, true);

alarm[0] = 1;
