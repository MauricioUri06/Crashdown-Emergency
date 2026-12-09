
global.previous_room = room;
global.respawn_room = Lobby;
global.list_used = ds_list_create();
global.list_chat = ds_queue_create();

// fundido -----------------
global.fade = 0;
global.fade_dir = 0; // 1 oscurece, -1 aclara
