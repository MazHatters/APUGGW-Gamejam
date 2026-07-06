// Door moving execution
if (is_door == true && is_active == true)
{
	if (moved_x != movex)
	{
		var step_x = sign(movex) * move_speed;
		x += step_x;
		moved_x += step_x;
	}
	if (moved_y != movey)
	{
		var step_y = sign(movey) * move_speed;
		y += step_y;
		moved_y += step_y;
	}
}

// Platform existing execution
if (is_platform == true)
{
	if (is_active == true)
		image_alpha = 1;
	else
		image_alpha = 0.5;
}

// Colour matching box with collision and basic physics
if (is_box == true)
{
	// TODO: Implement box physics
}

