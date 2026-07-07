// Interact that changes player colour
if (type == "colour switch")
{
	switch (colour_type)
	{
		case "cyan":
		{
			if (other.is_player_1 == true)
				other.sprite_index = sMouse_idle_cyan;
			else
				other.sprite_index = sRat_idle_cyan;
			other.player_colour = colour_type;
			other.current_colour = colour_type;
			break;
		}
		case "magenta":
		{
			if (other.is_player_1 == true)
				other.sprite_index = sMouse_idle_magenta;
			else
				other.sprite_index = sRat_idle_magenta;
			other.player_colour = colour_type;
			other.current_colour = colour_type;
			break;
		}
		case "yellow":
		{
			if (other.is_player_1 == true)
				other.sprite_index = sMouse_idle_yellow;
			else
				other.sprite_index = sRat_idle_yellow;
			other.player_colour = colour_type;
			other.current_colour = colour_type;
			break;
		}
		case "black":
		{
			if (other.is_player_1 == true)
				other.sprite_index = sMouse_idle_black;
			else
				other.sprite_index = sRat_idle_black;
			other.player_colour = colour_type;
			other.current_colour = colour_type;
			break;
		}
	}
}

// Interact that scans for other interactables with the same ID to activate them
else if (type == "button")
{
	if (other.interact)
	{
		var my_id = inst_id;
		with (oInteractable)
		{
			if (inst_id == my_id)
			{
				if (is_active == false)
					is_active = true;
			}
		}
		//image_index = 4; // <- Visually changes to show that it is a one time use button
	}
}

// Interactable that teleports the player to target coordinates
else if (type == "teleporter")
{
	if (other.player_colour == colour_type)
	{
		other.x = target_x;
		other.y = target_y;
	}
}

// The key that the player needs to be able to get to the next stage
else if (type == "key")
{
	other.has_key = true;
	instance_destroy();
}

// The exit, checks wether the player who got the key, has the key, before moving them to the next stage 
else if (type == "exit")
{
	if (other.has_key == true)
		room_goto_next();
}

// Lasers, nuff said, if player touch, room resets
else if (type == "laser")
	room_restart();

// Box, if the player is the same colour as the box, set the collision flag for the box to be true
else if (type == "box")
{
	if (other.player_colour == colour_type)
		collide = true;
	else
		collide = false;
}