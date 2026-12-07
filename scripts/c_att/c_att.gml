function c_att(){
	switch(weapon)
	{
		case "sword":
			image_index = 0;
			instance_create_depth(x,y,depth,o_sword);
		break;
		
		case "pistol":
			image_index = 0;
			image_speed = 0;
			obj = instance_create_layer(mouse_x, mouse_y, "Instances", o_reticle);
		break;
		
	}
}