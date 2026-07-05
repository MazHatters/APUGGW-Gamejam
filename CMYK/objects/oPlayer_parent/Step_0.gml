// Controls
if (is_player_1 == true)
{
	right = keyboard_check(vk_right);
	left = keyboard_check(vk_left);
	jump = keyboard_check_pressed(vk_up);
	interact = keyboard_check_pressed(vk_down);
	colour_switch = keyboard_check_pressed(vk_control);
}
else if (is_player_1 == false)
{
	right = keyboard_check(ord("D"));
	left = keyboard_check(ord("A"));
	jump = keyboard_check_pressed(ord("W"));
	interact = keyboard_check_pressed(ord("S"));
	colour_switch = keyboard_check_pressed(vk_shift);
}

// Switch colours
if (colour_switch)
{
	if (current_colour == "cyan")
		current_colour = "magenta";
	else if (current_colour == "magenta")
		current_colour = "cyan";
	else if (current_colour == "yellow")
		current_colour = "black";
	else if (current_colour == "black")
		current_colour = "yellow";
	image_index++;
}

// Calculation for input direction (-1 for left, 1 for right, 0 for idle)
var move_dir = right - left;

// Check for ground
var is_grounded = place_meeting(x, y + 1, oWall);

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

// Coyote jump execution
if (jump && coyote_timer > 0)
{
	vsp = jump_vel;
	coyote_timer = 0;
}

move_and_collide(hsp, vsp, oWall);