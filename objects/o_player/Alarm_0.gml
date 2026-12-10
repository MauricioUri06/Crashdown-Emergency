/// @description Recharge
taser_charges += 1;

if(taser_charges > taser_charges_max)
{
	taser_charges = taser_charges_max;
}

if(taser_charges < taser_charges_max)
{
	alarm[0] = 90;
}