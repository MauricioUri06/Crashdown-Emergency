/// @description Interact

if(solved) exit;

o_player.move = 0;
o_player.dir_mov = -1;
o_player.speed_mov = 0;

if(o_player.has_decoder)
{
	image_index = 1;
	obj = instance_create_depth(0, 0, -10000, o_decoder);
	obj.panel = id;
	obj.level = level;
}
else
{
	ds_queue_enqueue(global.list_chat, "(El panel esta bloqueado. Necesito un decodificador.)");
	instance_create_depth(0, 0, -10000, o_chat);
}
