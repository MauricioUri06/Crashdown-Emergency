/// @description Interact

o_player.move = 0;
o_player.dir_mov = -1;
o_player.speed_mov = 0;

ds_queue_enqueue(global.list_chat, text);

instance_create_depth(0, 0, -10000, o_chat);