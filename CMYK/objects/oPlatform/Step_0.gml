is_active = false;

// Check if this specific instance has the permanent override authorized
if (stay_active == true)
	is_active = true;

// Scans for pressure plates
if (is_active == false)
{
	var my_id = inst_id;
	
	with (oPressure_plate)
	{
		if (inst_id == my_id)
		{
			// Check if a player or box is standing on this specific plate
			var check_player = instance_place(x, y - 1, oPlayer_parent);
			var check_box = instance_place(x, y - 1, oBox);
			
			if (check_player != noone || check_box != noone)
			{
				other.is_active = true;
			}
		}
	}
}

// Scans for buttons
if (is_active == false)
{
	var my_id = inst_id;
	
	with (oButton)
	{
		if (inst_id == my_id)
		{
			if (is_active == true)
			{
				other.is_active = true;
			}
		}
	}
}

// Visual representation updates based on transmission state
if (is_active == true)
	image_alpha = 1;
else
	image_alpha = 0;
