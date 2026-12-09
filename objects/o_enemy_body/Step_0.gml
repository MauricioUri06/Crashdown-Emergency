if(invi > 0)
{
	invi -= 1;
}

// death ---------------
if(hp <= 0)
{
	dying = 1;
}
if(dying == 1)
{
	move = 0;
	speed = 0;
	image_alpha -= 0.05;
	if(image_alpha <= 0)
	{
		instance_destroy();
	}
}

// flash ---------------
if(invi > 0)
{
	image_blend = c_red;
}
else
{
	image_blend = c_white;
}