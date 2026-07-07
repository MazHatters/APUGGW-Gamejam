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

// Horizontal collision
var hit_wall = place_meeting(x + hsp, y, oWall);
var hit_platform = false;
var box_to_push = noone;

with (oInteractable)
{
	if (place_meeting(x - other.hsp, y, other.id))
	{
		if (type == "platform" && is_active == true && colour_type == other.current_colour)
			hit_platform = true;
			
		if (type == "box" && colour_type == other.current_colour)
			box_to_push = id;
			
		if (type == "door")
			hit_wall = true;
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
			// Check what interactable is directly in the path of the box
			var check_other = instance_place(x + push_dir, y, oInteractable);
			
			// Verify if the wall ahead is an actual solid wall or just a decorative/embedded pressure plate floor
			var hit_solid_wall = place_meeting(x + push_dir, y, oWall);
			
			// If there is an interactable right where the wall is, check if it's a pressure plate
			var check_plate_here = instance_place(x + push_dir, y, oInteractable);
			if (check_plate_here != noone)
			{
				if (check_plate_here.type == "pressure plate")
					// The wall under a pressure plate is safe to pass through!
					hit_solid_wall = false; 
			}
			
			// Blocked only if it hits a real wall, a closed door, or another solid box
			var box_blocked = hit_solid_wall || 
			                  (check_other != noone && (check_other.type == "door" || check_other.type == "box"));
			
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

// Horizontal pixel snapping
if (hit_wall || hit_platform)
{
	while (true)
	{
		var next_x = x + sign(hsp);
		var check_plat = instance_place(next_x, y, oInteractable);
		
		var wall_block = place_meeting(next_x, y, oWall) || (check_plat != noone && check_plat.type == "door");
		var plat_block = (check_plat != noone && check_plat.type == "platform" && check_plat.is_active == true && check_plat.colour_type == current_colour);
		
		if (!wall_block && !plat_block)
			x = next_x;
		else
			break;
	}
	hsp = 0;
}
x += hsp;

// Vertical collision
var inst_v = instance_place(x, y + vsp, oInteractable);

var hit_floor = place_meeting(x, y + vsp, oWall) || (inst_v != noone && inst_v.type == "door");
var hit_platform_v = (inst_v != noone && ((inst_v.type == "platform" && inst_v.is_active == true && inst_v.colour_type == current_colour) || (inst_v.type == "box" && inst_v.colour_type == current_colour)));

// Vertical pixel snapping
if (hit_floor || hit_platform_v)
{
	while (true)
	{
		var next_y = y + sign(vsp);
		var check_plat_v = instance_place(x, next_y, oInteractable);
		
		var wall_block_v = place_meeting(x, next_y, oWall) || (check_plat_v != noone && check_plat_v.type == "door");
		var plat_block_v = (check_plat_v != noone && ((check_plat_v.type == "platform" && check_plat_v.is_active == true && check_plat_v.colour_type == current_colour) || (check_plat_v.type == "box" && check_plat_v.colour_type == current_colour)));
		
		if (!wall_block_v && !plat_block_v)
			y = next_y;
		else
			break;
	}
	vsp = 0;
}
y += vsp;

// Ground detection
var inst_ground = instance_place(x, y + 1, oInteractable);

var on_wall = place_meeting(x, y + 1, oWall) || (inst_ground != noone && inst_ground.type == "door");
var on_platform = (inst_ground != noone && ((inst_ground.type == "platform" && inst_ground.is_active == true && inst_ground.colour_type == current_colour) || (inst_ground.type == "box" && inst_ground.colour_type == current_colour)));
var is_grounded = on_wall || on_platform;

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