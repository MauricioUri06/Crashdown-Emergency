/// @description Cambiar cuarto

global.previous_room = room;
global.fade_dir = -1; // empieza a aclarar en el otro cuarto
o_player.move = 1;
room_goto(target);
