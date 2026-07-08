// Check if there is a wall or an active platform/other box directly underneath
var box_on_wall = place_meeting(x, y + 1, oWall);
var box_on_floor = false;
	
var inst_below = instance_place(x, y + 1, oPlatform);
if (inst_below != noone)
{
	// FIX: Stand on platforms of the same color, other boxes, OR pressure plates / buttons
	if (inst_below.is_active == true && inst_below.colour_type == colour_type) 
		box_on_floor = true;
}

if (box_on_floor == false)
{
	var check_box_below = instance_place(x, y + 1, oBox);
	if (check_box_below != noone)
		box_on_floor = true;
}

if (box_on_floor == false)
{
	var check_plate_below = instance_place(x, y + 1, oPressure_plate);
	if (check_plate_below != noone)
		box_on_floor = true;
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
		
		var check_plat_below = instance_place(x, next_box_y, oPlatform);
		if (check_plat_below != noone)
		{
			// FIX: Block downward movement if hitting a platform, box, pressure plate, or button
			if (check_plat_below.is_active == true && check_plat_below.colour_type == colour_type) 
				block_interact = true;
		}
		
		if (block_interact == false)
		{
			if (position_meeting(x, next_box_y, oBox) || position_meeting(x, next_box_y, oPressure_plate))
				block_interact = true;
		}

		if (!block_wall && !block_interact)
		{
			y += 1;
			fall_speed -= 1;
		}
		else
			break; // Hit the ground safely
	}
}