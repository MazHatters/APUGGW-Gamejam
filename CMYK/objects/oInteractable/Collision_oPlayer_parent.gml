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
	if (other.interact)
	{
		var my_id = insts_id;
		with (oInteractable)
		{
			if (insts_id == my_id)
			{
				// This basically makes the corresponding door, laser or platform activate/deactivate
				if (is_active == false)
					is_active = true;
				else if (is_active == true)
					is_active = false;
			}
		}
		//image_index = 4;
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

// The key that the player needs to be able to get to the next stage
else if (is_key == true)
{
	other.has_key = true;
	instance_destroy();
}

// The exit, checks wether the player who got the key, has the key, before moving them to the next stage 
else if (is_exit == true)
{
	if (other.has_key == true)
		room_goto_next();
}

// Lasers, nuff said, if player touch, room resets
else if (is_laser == true)
	room_restart();

// Box, if the player is the same colour as the box, set the collision flag for the box to be true
else if (is_box == true)
{
	if (other.current_colour == colour_type)
		collide = true;
	else
		collide = false;
}