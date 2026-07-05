if (other.interact)
{
	if (other.is_player_1 == true)
	{
		if (other.current_colour == "cyan" && colour_type == "cyan")
		{
			instance_destroy();
		}
		else if (other.current_colour == "magenta" && colour_type == "magenta")
		{
			instance_destroy();
		}
	}
	else if (other.is_player_1 == false)
	{
		if (other.current_colour == "yellow" && colour_type == "yellow")
		{
			instance_destroy();
		}
		else if (other.current_colour == "black" && colour_type == "black")
		{
			instance_destroy();
		}
	}
}
