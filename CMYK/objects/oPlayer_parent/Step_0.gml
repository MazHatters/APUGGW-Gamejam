// Controls for each player respectively
if (is_player_1 == true)
{
	right = keyboard_check(vk_right);
	left = keyboard_check(vk_left);
	jump = keyboard_check_pressed(vk_up);
	interact = keyboard_check_pressed(vk_down);
}
else if (is_player_1 == false)
{
	right = keyboard_check(ord("D"));
	left = keyboard_check(ord("A"));
	jump = keyboard_check_pressed(ord("W"));
	interact = keyboard_check_pressed(ord("S"));
}

// Calculation for input direction (-1 for left, 1 for right, 0 for idle)
var move_dir = right - left;

// Horizontal momentum
if (move_dir != 0)
{
	hsp += move_dir * accel;
	hsp = clamp(hsp, -max_speed, max_speed);
}
else
{
	if (hsp != 0)
	{
		var hsp_dir = sign(hsp);
		hsp -= hsp_dir * friction_val;
		
		if (sign(hsp) != hsp_dir)
			hsp = 0;
	}
}

// Ride moving doors horizontally if standing on top of one
var inst_door_above = instance_place(x, y + 1, oDoor);
if (inst_door_above != noone)
{
	x += inst_door_above.moved_x;
	y += inst_door_above.moved_y;
}

// Horizontal collision
var hit_wall = place_meeting(x + hsp, y, oWall) || place_meeting(x + hsp, y, oDoor);
var hit_platform = false;
var box_to_push = noone;

// Query standalone platform assets ahead
with (oPlatform)
{
	if (place_meeting(x - other.hsp, y, other.id))
	{
		if (is_active == true && colour_type == other.current_colour)
			hit_platform = true;
	}
}

// Query standalone box assets ahead
with (oBox)
{
<<<<<<< HEAD
	if (place_meeting(x - other.hsp, y, other.id))
=======
	// Corrected vector logic: Check if the player moving forward will hit the box
	if (place_meeting(x, y, other))
	{
		if (colour_type == other.current_colour)
			box_to_push = id;
	}
	
	// Backup check: Check if player is right next to the box in their moving direction
	if (place_meeting(x - sign(other.hsp), y, other.id) && other.hsp != 0)
>>>>>>> gameplay
	{
		if (colour_type == other.current_colour)
			box_to_push = id;
	}
}

// Pushable box interaction
if (box_to_push != noone)
{
	hsp *= 0.5; 
	with (box_to_push)
	{
		var push_dir = sign(other.hsp);
		var pixels_to_push = abs(other.hsp);
		
		while (pixels_to_push > 0)
		{
<<<<<<< HEAD
			// Check what interactable is directly in the path of the box
			var check_other_box = instance_place(x + push_dir, y, oBox);
			var check_door = instance_place(x + push_dir, y, oDoor);
			
			// Verify if the wall ahead is an actual solid wall or just a decorative/embedded pressure plate floor
			var hit_solid_wall = place_meeting(x + push_dir, y, oWall) || (check_door != noone);
			
			// If there is an interactable right where the wall is, check if it's a pressure plate
			var check_plate_here = instance_place(x + push_dir, y, oPressure_plate);
			if (check_plate_here != noone)
			{
				// The wall under a pressure plate is safe to pass through!
				hit_solid_wall = false; 
			}
			
			// Blocked only if it hits a real wall, a closed door, or another solid box
=======
			var check_other_box = instance_place(x + push_dir, y, oBox);
			var check_door = instance_place(x + push_dir, y, oDoor);
			
			var hit_solid_wall = place_meeting(x + push_dir, y, oWall) || (check_door != noone);
			
			var check_plate_here = instance_place(x + push_dir, y, oPressure_plate);
			if (check_plate_here != noone)
			{
				hit_solid_wall = false; 
			}
			
>>>>>>> gameplay
			var box_blocked = hit_solid_wall || (check_other_box != noone);
			
			if (!box_blocked)
			{
				x += push_dir;
				pixels_to_push -= 1;
			}
			else
			{
				other.hsp = 0;
				break;
			}
		}
	}
}

// Direct horizontal velocity termination (No snapping loop)
if (hit_wall || hit_platform)
{
	hsp = 0;
}
x += hsp;

// Vertical collision
var inst_v_box = instance_place(x, y + vsp, oBox);

var hit_floor = place_meeting(x, y + vsp, oWall) || place_meeting(x, y + vsp, oDoor);
var hit_box_v = (inst_v_box != noone && inst_v_box.colour_type == current_colour);
var hit_platform_v = false;

// Scan ALL platforms to see if at least one valid vertical collision registers
with (oPlatform)
{
	if (is_active == true && colour_type == other.current_colour)
	{
		if (place_meeting(x, y - other.vsp, other.id))
			hit_platform_v = true;
	}
}

// Vertical pixel snapping
if (hit_floor || hit_platform_v || hit_box_v)
{
	while (true)
	{
		var next_y = y + sign(vsp);
		var check_box_v = instance_place(x, next_y, oBox);
		
		var wall_block_v = place_meeting(x, next_y, oWall) || place_meeting(x, next_y, oDoor);
		var box_block_v = (check_box_v != noone && check_box_v.colour_type == current_colour);
		var plat_block_v = false;
		
		// Verify pixel snaps against all valid platforms individually
		with (oPlatform)
		{
			if (is_active == true && colour_type == other.current_colour)
			{
				if (place_meeting(x, y - sign(other.vsp), other.id))
					plat_block_v = true;
			}
		}
		
		if (!wall_block_v && !plat_block_v && !box_block_v)
			y = next_y;
		else
			break;
	}
	vsp = 0;
}
y += vsp;

// Ground detection
var inst_g_box = instance_place(x, y + 1, oBox);

var on_wall = place_meeting(x, y + 1, oWall) || place_meeting(x, y + 1, oDoor);
var on_box = (inst_g_box != noone && inst_g_box.colour_type == current_colour);
var on_platform = false;

// Scan ALL platforms concurrently to safeguard grounded integrity at intersections
with (oPlatform)
{
	if (is_active == true && colour_type == other.current_colour)
	{
		if (place_meeting(x, y - 1, other.id))
			on_platform = true;
	}
}

var is_grounded = on_wall || on_platform || on_box;

// Coyote timer management
if (is_grounded)
{
	coyote_timer = coyote_duration;
	if (vsp > 0)
		vsp = 0;
}
else
{
	coyote_timer -= 1;
	vsp += grav;
}

// Coyote jump execution
if (jump && coyote_timer > 0)
{
	vsp = jump_vel;
	coyote_timer = 0;
	audio_play_sound(soJump, 1, false, 0.7, 0, random_range(1, 2));
}

// State machine and animation engine
if (is_grounded == false)
	state = "jump";
else if (hsp != 0)
	state = "walk";
else
	state = "idle";

	// handle sprite direction facing
if (move_dir != 0)
	facing = move_dir;

	// Store history of previous sprite before updating
var prev_sprite = sprite_index;

	// Run custom FSM here
update_player_sprite(state);

	// Reset image counter ONLY if sprite asset changed
if (sprite_index != prev_sprite)
{
	image_index = 0;
	image_speed = 1;	// <- Restores animation speed if the player was in jump state
}

	// Making the jump animation only loop once
if (state == "jump")
{
	if (image_index >= image_number - 1)	
	{
		image_speed = 0;
		image_index = image_number - 1;	// <- Freezes on the last frame
	}
}
	// Adjust horizontal axis rendering
image_xscale = facing;