// Door moving execution
if (type ==  "door")
{
	if (is_active == true)
	{
		if (moved_x != movex)
		{
			var step_x = sign(movex) * move_speed;
			x += step_x;
			moved_x += step_x;
		}
		if (moved_y != movey)
		{
			var step_y = sign(movey) * move_speed;
			y += step_y;
			moved_y += step_y;
		}
	}
	else
	{
		if (moved_x != 0)
		{
			var step_x = sign(movex) * move_speed;
			x -= step_x;
			moved_x -= step_x;
		}
		if (moved_y != 0)
		{
			var step_y = sign(movey) * move_speed;
			y -= step_y;
			moved_y -= step_y;
		}
	}
}

// Platform existing execution
if (type == "platform")
{
	if (is_active == true)
		image_alpha = 1;
	else
		image_alpha = 0;
}

// Handling laser logic, if pressure plate is no longer pressed, the laser should go back to inital position
if (type == "laser")
{
	if (is_active == true)
	{
		if (moved_x != movex)
		{
			var step_x = sign(movex) * move_speed;
			x += step_x;
			moved_x += step_x;
		}
		if (moved_y != movey)
		{
			var step_y = sign(movey) * move_speed;
			y += step_y;
			moved_y += step_y;
		}
		was_activated = true;
	}
	else
	{
		if (was_activated == true) // <- Only triggers if previously activated
		{
			if (moved_x != 0) // <- Moves the laser back to its initial position
			{
				var step_x = sign(moved_x) * move_speed;
				x -= step_x; // <- Decrements x position to move back 
				moved_x -= step_x;
			}	
			if (moved_y != 0)  // <- Moves the laser back to its initial position
			{
				var step_y = sign(moved_y) * move_speed;
				y -= step_y; // <- Decrements y to move back
				moved_y -= step_y;
			}
		}
	}
	// Reset signal for the next frame if linked to pressure plates
	is_active = false;
}

// Apply gravity only if this instance is a box
if (type == "box")
{
    // Check if there is a wall or an active platform/other box directly underneath
    var box_on_wall = place_meeting(x, y + 1, oWall);
    var box_on_floor = false;
    
    var inst_below = instance_place(x, y + 1, oInteractable);
    if (inst_below != noone)
    {
        // FIX: Stand on platforms of the same color, other boxes, OR pressure plates / buttons
        if ((inst_below.type == "platform" && inst_below.is_active == true && inst_below.colour_type == colour_type) 
			|| inst_below.type == "box" 
			|| inst_below.type == "pressure plate" 
			|| inst_below.type == "button")
        {
            box_on_floor = true;
        }
    }
    
    // Fall if not grounded
    if (!box_on_wall && !box_on_floor)
    {
        var fall_speed = 6; 
        
        while (fall_speed > 0)
        {
            var next_box_y = y + 1;
            var block_wall = place_meeting(x, next_box_y, oWall);
            var block_interact = false;
            
            var check_below = instance_place(x, next_box_y, oInteractable);
            if (check_below != noone)
            {
                // FIX: Block downward movement if hitting a platform, box, pressure plate, or button
                if ((check_below.type == "platform" && check_below.is_active == true && check_below.colour_type == colour_type) 
					|| check_below.type == "box" 
					|| check_below.type == "pressure plate" 
					|| check_below.type == "button")
				{
                    block_interact = true;
				}
            }
            
            if (!block_wall && !block_interact)
            {
                y += 1;
                fall_speed -= 1;
            }
            else
            {
                break; // Hit the ground safely
            }
        }
    }
}


// Pressure plate detection execution
if (type == "pressure plate")
{
	var activated = false;

	// Check if a player is standing directly on top of the plate
	var check_player = instance_place(x, y - 1, oPlayer_parent);
	if (check_player != noone)
		activated = true;

	// Check if an interactable object is on top and verify if it is a box
	var check_box = instance_place(x, y - 1, oInteractable);
	if (check_box != noone)
	{
		if (check_box.type == "box")
			activated = true;
	}

	// Broadcast the active state to all corresponding interactables with the same ID
	if (activated == true)
	{
		var my_id = inst_id;
		with (oInteractable)
		{
			if (inst_id == my_id)
				is_active = true;
		}
	}
}
