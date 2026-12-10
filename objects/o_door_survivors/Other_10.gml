/// @description Interact

o_player.move = 0;
o_player.dir_mov = -1;
o_player.speed_mov = 0;

if(!has_interacted)
{
	ds_queue_enqueue(global.list_chat, "..... Hola? hay alguien ahi?!");
	ds_queue_enqueue(global.list_chat, "No lo puedo creer!!! Alguien mas sobrevivió. Quizas aún haya posibilidad de arreglar esto.");
	ds_queue_enqueue(global.list_chat, "Disculpa la puerta cerrada. Tuvimos que bloquearla para protegernos.");
	ds_queue_enqueue(global.list_chat, "Escuchame. No tenemos mucho tiempo. La nave esta por impactar con el planeta cercano debido a una falla en el generador.");
	ds_queue_enqueue(global.list_chat, "Debes ir y redistribuir toda la energia hacia los propulsores antes de que sea demasiado tarde.");
	ds_queue_enqueue(global.list_chat, "El interruptor de la puerta esta roto. Asi que no podremos ayudarte.");
	ds_queue_enqueue(global.list_chat, "Eres nuestra unica esperanza.");
	ds_queue_enqueue(global.list_chat, "Suerte.");
	has_interacted = 1;
}
else
{
	ds_queue_enqueue(global.list_chat, "(Los sobrevivientes estan del otro lado.)");
	ds_queue_enqueue(global.list_chat, "(debo actuar rapido antes de que sea demasiado tarde)");
}

instance_create_depth(0, 0, -10000, o_chat);