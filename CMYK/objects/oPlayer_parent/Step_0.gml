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

// --- HORIZONTAL COLLISION ---
var inst_h = instance_place(x + hsp, y, oInteractable);

// Doors act exactly like oWall, platforms require colour and active checks
var hit_wall = place_meeting(x + hsp, y, oWall) || (inst_h != noone && inst_h.type == "door");
var hit_platform = (inst_h != noone && inst_h.type == "platform" && inst_h.is_active == true && inst_h.colour_type == player_colour);

// Pushable box interaction
if (inst_h != noone && inst_h.type == "box" && inst_h.colour_type == player_colour)
{
	hsp *= 0.5; 
	with (inst_h)
	{
		var push_dir = sign(other.hsp);
		var pixels_to_push = abs(other.hsp);
		
		while (pixels_to_push > 0)
		{
			var check_other = instance_place(x + push_dir, y, oInteractable);
			var box_blocked = place_meeting(x + push_dir, y, oWall) || 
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
		var plat_block = (check_plat != noone && check_plat.type == "platform" && check_plat.is_active == true && check_plat.colour_type == player_colour);
		
		if (!wall_block && !plat_block)
			x = next_x;
		else
			break;
	}
	hsp = 0;
}
x += hsp;

// --- VERTICAL COLLISION ---
var inst_v = instance_place(x, y + vsp, oInteractable);

var hit_floor = place_meeting(x, y + vsp, oWall) || (inst_v != noone && inst_v.type == "door");
var hit_platform_v = (inst_v != noone && ((inst_v.type == "platform" && inst_v.is_active == true && inst_v.colour_type == player_colour) || (inst_v.type == "box" && inst_v.colour_type == player_colour)));

// Vertical pixel snapping
if (hit_floor || hit_platform_v)
{
	while (true)
	{
		var next_y = y + sign(vsp);
		var check_plat_v = instance_place(x, next_y, oInteractable);
		
		var wall_block_v = place_meeting(x, next_y, oWall) || (check_plat_v != noone && check_plat_v.type == "door");
		var plat_block_v = (check_plat_v != noone && ((check_plat_v.type == "platform" && check_plat_v.is_active == true && check_plat_v.colour_type == player_colour) || (check_plat_v.type == "box" && check_plat_v.colour_type == player_colour)));
		
		if (!wall_block_v && !plat_block_v)
			y = next_y;
		else
			break;
	}
	vsp = 0;
}
y += vsp;

// --- GROUND & ENVIRONMENT DETECTION ---
var inst_ground = instance_place(x, y + 1, oInteractable);

var on_wall = place_meeting(x, y + 1, oWall) || (inst_ground != noone && inst_ground.type == "door");
var on_platform = (inst_ground != noone && ((inst_ground.type == "platform" && inst_ground.is_active == true && inst_ground.colour_type == player_colour) || (inst_ground.type == "box" && inst_ground.colour_type == player_colour)));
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


// --- STATE MACHINE & ANIMATION ENGINE ---

// 1. Evaluate movement state flags
if (!is_grounded)
{
	state = "jump";
}
else if (hsp != 0)
{
	state = "walk";
}
else
{
	state = "idle";
}

// 2. Control sprite facing orientation tracking flip parameters
if (move_dir != 0)
{
	facing = move_dir;
}

// 3. Dynamic lookup using the direct variable definition argument string
var target_sprite_name = character_prefix + state + "_" + player_colour;
var target_sprite = asset_get_index(target_sprite_name);

// Apply asset swap safely if match found in assets folder hierarchy
if (target_sprite != -1)
{
	if (sprite_index != target_sprite)
	{
		sprite_index = target_sprite;
		image_index = 0; // Reset frame index counter back to start frame
	}
}

// Render dynamic mirror flip handling
image_xscale = facing;