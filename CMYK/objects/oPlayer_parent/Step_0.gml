// Controls
var right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var jump = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))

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

// Coyote jump exec
if (jump && coyote_timer > 0)
{
	vsp = jump_vel;
	coyote_timer = 0;
}

move_and_collide(hsp, vsp, oWall);