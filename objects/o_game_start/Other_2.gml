global.previous_room = room;
global.list_used = ds_list_create();
global.list_chat = ds_queue_create();

// fundido -----------------
global.fade = 0;
global.fade_dir = 0; // 1 oscurece, -1 aclara

// sonido ambiente -----------------
audio_play_sound(snd_ambient, 0, true);
