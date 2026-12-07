function c_change_weapon(){
	switch(argument0)
	{
		case "sword":
			o_player.weapon = "sword";
			
			o_player.s_att_right = s_sword_right;
			o_player.s_att_up = s_sword_up;
			o_player.s_att_down = s_sword_down;
		break;
			
		case "pistol":
			o_player.weapon = "pistol";
			
			o_player.s_att_right = s_pistol_right;
			o_player.s_att_up = s_pistol_up;
			o_player.s_att_down = s_pistol_down;
		break;
	}
}