/// @description Cambiar cuarto

global.fade_dir = -1; // empieza a aclarar

// primero la cinematica -----------------
if(room == Room_menu and !instance_exists(o_cinematica))
{
	instance_create_layer(0,0,"Instances",o_cinematica);
}
else
{
	room_goto_next();
}
