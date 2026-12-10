other.hp += 25;
if(other.hp > other.hp_max)
{
	other.hp = other.hp_max;
}
instance_destroy();