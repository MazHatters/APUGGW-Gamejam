// 1. Apply Gravity Acceleration natively if not grounded
var box_on_wall = place_meeting(x, y + 1, oWall);
var box_on_floor = false;

// Check platforms below
var inst_below = instance_place(x, y + 1, oPlatform);
if (inst_below != noone)
{
	if (inst_below.is_active == true && inst_below.colour_type == colour_type) 
		box_on_floor = true;
}

// Check other boxes below
if (box_on_floor == false)
{
	var check_box_below = instance_place(x, y + 1, oBox);
	if (check_box_below != noone)
		box_on_floor = true;
}

// Check pressure plates below
if (box_on_floor == false)
{
	var check_plate_below = instance_place(x, y + 1, oPressure_plate);
	if (check_plate_below != noone)
		box_on_floor = true;
}

// Apply vertical velocity changes
if (!box_on_wall && !box_on_floor)
{
	if (vsp < max_fall_speed)
		vsp += grav;
}
else
{
	vsp = 0; // Lock velocity to zero if grounded
}

// 2. Vertical Collision & Snapping Loop
if (vsp != 0)
{
	var sign_y = sign(vsp);
	var pixels_to_move = abs(ceil(vsp));
	
	while (pixels_to_move > 0)
	{
		var next_y = y + sign_y;
		
		var hit_wall_v = place_meeting(x, next_y, oWall);
		var hit_box_v = false;
		var hit_plat_v = false;
		
		// Check boxes ahead
		var check_box = instance_place(x, next_y, oBox);
		if (check_box != noone)
			hit_box_v = true;
			
		// Check plates ahead
		var check_plate = instance_place(x, next_y, oPressure_plate);
		if (check_plate != noone)
			hit_box_v = true; // Handle plates like solid ground for boxes
			
		// Check platforms ahead
		var check_plat = instance_place(x, next_y, oPlatform);
		if (check_plat != noone)
		{
			if (check_plat.is_active == true && check_plat.colour_type == colour_type)
				hit_plat_v = true;
		}
		
		// Move or terminate
		if (!hit_wall_v && !hit_box_v && !hit_plat_v)
		{
			y += sign_y;
			pixels_to_move -= 1;
		}
		else
		{
			vsp = 0;
			break;
		}
	}
}