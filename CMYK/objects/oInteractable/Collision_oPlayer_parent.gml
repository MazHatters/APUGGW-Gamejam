if (is_colour_switch == true)
{
	switch (colour_type)
	{
		// Cyan colour
		case "cyan":
		{
			other.current_colour = other.colour_palette[colour_index.cyan];
			other.image_index = colour_index.cyan;
			break;
		}
		
		// Magenta colour
		case "magenta":
		{
			other.current_colour = other.colour_palette[colour_index.magenta];
			other.image_index = colour_index.magenta;
			break;
		}
		
		// Yellow colour
		case "yelllow":
		{
			other.current_colour = other.colour_palette[colour_index.yellow];
			other.image_index = colour_index.yellow;
			break;
		}
		
		// Black colour
		case "black":
		{
			other.current_colour = other.colour_palette[colour_index.black];
			other.image_index = colour_index.black;
			break;
		}
	}
}

else if (is_button == true)
{
	if (other.interact)
	{
		if (other.current_colour == colour_type)
		{
			// DO SOMETHING
		}
	}
}

else if (is_box == true)
{
	if (other.current_colour == colour_type)
	{
		// HANDLE BOX PHYSICS	
	}
}

else if (is_teleporter == true)
{
	if (other.current_colour == colour_type)
	{
		// HANDLE TELEPORT COORDS	
	}
}