///@description Respawn

room_restart();
x = xstart;
y = ystart;
global.fade_dir = -1; // empieza a aclarar

// RESET STATS --------------

hp = hp_max;
invi = 0;
move = 1;
dead = 0;
visible = 1;
//ds_list_clear(global.list_used);
