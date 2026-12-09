if(other.stunned == 0)
{
	instance_create_depth(x,y,other.depth-300,o_spark_taser);
}

other.stunned = 1;