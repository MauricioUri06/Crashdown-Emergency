/// @description Interact
o_player.move = 0;
o_player.dir_mov = -1;
o_player.speed_mov = 0;

if(string1!="")ds_queue_enqueue(global.list_chat,string1);
if(string2!="")ds_queue_enqueue(global.list_chat,string2);
if(string3!="")ds_queue_enqueue(global.list_chat,string3);
if(string4!="")ds_queue_enqueue(global.list_chat,string4);
if(string5!="")ds_queue_enqueue(global.list_chat,string5);

instance_create_layer(0,0,"control",o_chat);
