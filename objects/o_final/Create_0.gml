// control ---------------
oscuro = 1; // los primeros 3 segundos la pantalla queda negra
listo = 0; // se puede salir 5 segundos despues de aclarar
alarm[0] = 180;

// pantalla negra y sin musica -----------------
global.fade = 1;
global.fade_dir = 0;
audio_stop_all();

// el jugador es persistente, se esconde
o_player.visible = 0;
o_player.move = 0;
o_player.att = 0;
