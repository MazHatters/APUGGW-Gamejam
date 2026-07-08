var activated = false;

// Check if a player or box is standing directly on top of the plate
var check_player = instance_place(x, y - 1, oPlayer_parent);
if (check_player != noone)
	activated = true;

var check_box = instance_place(x, y - 1, oBox);
if (check_box != noone)
	activated = true;

// AUDIO TRIGGER MATRIX: Detect changes between frames
if (activated == true && was_activated == false)
{
	// Triggers EXACTLY ONCE the frame something steps ON the plate
	audio_play_sound(soPlateon, 1, false);
}
else if (activated == false && was_activated == true)
{
	// Triggers EXACTLY ONCE the frame everything steps OFF the plate
	audio_play_sound(soPlateoff, 1, false);
}

// Broadcast live stream state ONLY to doors and lasers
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

// Save the current state into history for the next frame's comparison
was_activated = activated;