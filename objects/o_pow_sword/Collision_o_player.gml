c_change_weapon("sword");
other.has_sword = 1;
audio_play_sound(snd_item, 1, false);

other.get = s_find_sword;
other.image_index = 0;
other.image_speed = 1;
other.move = 0;
other.dir_mov = -1;
other.speed_mov = 0;

ds_queue_enqueue(global.list_chat, "Encontraste el machete!");
ds_queue_enqueue(global.list_chat, "Golpea con click izquierdo.");
ds_queue_enqueue(global.list_chat, "Presiona 1 para equiparlo.");
instance_destroy();
instance_create_depth(0, 0, -10000, o_chat);
