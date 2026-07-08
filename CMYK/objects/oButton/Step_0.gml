// Check if a player is standing directly on top of the button
var check_player = instance_place(x, y - 1, oPlayer_parent);
if (check_player != noone)
{
	// Toggle the button state ONLY on the exact frame the key is pressed
	if (check_player.interact == true)
	{
		if (is_active == false)
			is_active = true;
		else
			is_active = false;
		audio_play_sound(soLever, 1, false, 1, 0, random_range(1, 2));
	}
}

// Check if a box is resting directly on top of the button to hold it down
var check_box = instance_place(x, y - 1, oBox);
if (check_box != noone)
{
	is_active = true;
}

// Broadcast the active state to all corresponding platforms, doors, and lasers with the same ID
var my_id = inst_id;

with (oPlatform)
{
	if (inst_id == my_id)
		is_active = other.is_active;
}

with (oDoor)
{
	if (inst_id == my_id)
		is_active = other.is_active;
}

with (oLaser)
{
	if (inst_id == my_id)
		is_active = other.is_active;
}