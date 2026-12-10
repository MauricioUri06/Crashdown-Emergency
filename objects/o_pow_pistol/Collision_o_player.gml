c_change_weapon("pistol");
other.has_pistol = 1;
audio_play_sound(snd_item, 1, false);
other.taser_charges = other.taser_charges_max;
other.get = s_find_pistol;
other.image_index = 0;
other.image_speed = 1;
other.move = 0;
other.dir_mov = -1;
other.speed_mov = 0;

ds_queue_enqueue(global.list_chat, "Encontraste el taser!");
ds_queue_enqueue(global.list_chat, "Apunta con click derecho y dispara con click izquierdo.");
ds_queue_enqueue(global.list_chat, "Presiona 2 para equiparlo.");
instance_destroy();
instance_create_depth(0, 0, -10000, o_chat);
