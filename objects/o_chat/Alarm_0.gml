/// @description Captura

s_screen = sprite_create_from_surface(application_surface,0,0,1366,768,0,0,0,0);
instance_deactivate_all(1);
instance_activate_object(o_player);
instance_activate_object(o_inter_mask); //o_player lo usa en su Step
o_inter_mask.active = 0;

camera_x = camera_get_view_x(view_camera[0]);
camera_y = camera_get_view_y(view_camera[0]);

chat = ds_queue_head(global.list_chat);
ds_queue_dequeue(global.list_chat);
