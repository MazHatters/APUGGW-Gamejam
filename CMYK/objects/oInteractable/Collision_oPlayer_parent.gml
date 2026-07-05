// Interact that changes player colour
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
		case "yellow":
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

// Interact that scans for other interactables with the same ID to activate them
else if (is_button == true)
{
	if (other.interact && other.current_colour == colour_type)
	{
		var my_id = insts_id;
		with (oInteractable)
		{
			if (insts_id == my_id)
				is_active = true;
		}
		image_index = 4;
	}
}

// Interactable that teleports the player to target coordinates
else if (is_teleporter == true)
{
	if (other.current_colour == colour_type)
	{
		other.x = target_x;
		other.y = target_y;
	}
}