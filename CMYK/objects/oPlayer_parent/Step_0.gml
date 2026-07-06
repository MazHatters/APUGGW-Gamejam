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

  // Handles if the platform is active and the player is in the same colour
var inst_h = instance_place(x + hsp, y, oInteractable);
if (inst_h != noone)
{
	if (inst_h.is_platform == true && inst_h.is_active == true && inst_h.colour_type == current_colour)
		hit_platform = true;
}

  // Handles if a pushable box is directly ahead of the player
if (inst_h != noone)
{
	if (inst_h.is_box == true && inst_h.colour_type == current_colour)
	{
		// Reduce player speed when pushing a heavy object
		hsp *= 0.5; 
		
		// Move the box 1 pixel at a time, checking if the box hits a wall
		with (inst_h)
		{
			var push_dir = sign(other.hsp);
			var pixels_to_push = abs(other.hsp);
			
			while (pixels_to_push > 0)
			{
				var next_box_x = x + push_dir;
				var hit_wall_box = place_meeting(next_box_x, y, oWall);
				var hit_other_box = false;
				
				var check_other_box = instance_place(next_box_x, y, oInteractable);
				if (check_other_box != noone)
				{
					if (check_other_box.is_box == true)
						hit_other_box = true;
				}
				
				if (!hit_wall_box && !hit_other_box)
				{
					x += push_dir;
					pixels_to_push -= 1;
				}
				else
				{
					other.hsp = 0; // Box hit a wall, kill player speed
					break;
				}
			}
		}
	}
}

  // If hit_wall or hit_platform is true, commit pixel snapping
if (hit_wall || hit_platform)
{
	while (true)
	{
		var next_x = x + sign(hsp);
		var wall_block = place_meeting(next_x, y, oWall);
		var plat_block = false;
		
		var check_plat = instance_place(next_x, y, oInteractable);
		if (check_plat != noone)
		{
			if (check_plat.is_platform == true && check_plat.is_active == true && check_plat.colour_type == current_colour)
				plat_block = true;
		}
		
		if (!wall_block && !plat_block)
			x = next_x;
		else
			break;
	}
	hsp = 0;
}
x += hsp;

// Vertical collision
var hit_floor = place_meeting(x, y + vsp, oWall);
var hit_platform_v = false;

    // Handles if the platform is active and the player is in the same colour
var inst_v = instance_place(x, y + vsp, oInteractable);
if (inst_v != noone)
{
	if ((inst_v.is_platform == true && inst_v.is_active == true && inst_v.colour_type == current_colour) || (inst_v.is_box == true && inst_v.colour_type == current_colour))
		hit_platform_v = true;
}

    // If hit_floor or hit_platform_v is true, do pixel snapping
if (hit_floor || hit_platform_v)
{
	while (true)
	{
		var next_y = y + sign(vsp);
		var wall_block_v = place_meeting(x, next_y, oWall);
		var plat_block_v = false;
		
		var check_plat_v = instance_place(x, next_y, oInteractable);
		if (check_plat_v != noone)
		{
			if ((check_plat_v.is_platform == true && check_plat_v.is_active == true && check_plat_v.colour_type == current_colour) || (check_plat_v.is_box == true && check_plat_v.colour_type == current_colour))
				plat_block_v = true;
		}
		
		if (!wall_block_v && !plat_block_v)
			y = next_y;
		else
			break;
	}
	vsp = 0;
}
y += vsp;


// Check for ground
var on_wall = place_meeting(x, y + 1, oWall);
var on_platform = false;

var inst_ground = instance_place(x, y + 1, oInteractable);
if (inst_ground != noone)
{
	if ((inst_ground.is_platform == true && inst_ground.is_active == true && inst_ground.colour_type == current_colour) || (inst_ground.is_box == true && inst_ground.colour_type == current_colour))
		on_platform = true;
}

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