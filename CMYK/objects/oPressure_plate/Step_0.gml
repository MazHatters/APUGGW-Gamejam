var activated = false;

// Check if a player or box is standing directly on top of the plate
var check_player = instance_place(x, y - 1, oPlayer_parent);
if (check_player != noone)
	activated = true;

var check_box = instance_place(x, y - 1, oBox);
if (check_box != noone)
	activated = true;

// Broadcast live stream state ONLY to doors and lasers now
var my_id = inst_id;

with (oDoor)
{
	if (inst_id == my_id)
		is_active = activated;
}

with (oLaser)
{
	if (inst_id == my_id)
		is_active = activated;
}