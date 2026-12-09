if(sword_hit == other.id) exit;
sword_hit = other.id;

instance_create_depth(x+48,y+48,depth-300,o_spark_battery);

if(charge == 1 and o_player.has_charge == 0)
{
	o_player.has_charge = 1;
	charge = 0;
}
else if(o_player.has_charge == 1 and charge == 0)
{
	o_player.has_charge = 0;
	charge = 1;
}