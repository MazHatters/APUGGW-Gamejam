if (is_active == true)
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
	was_activated = true;
}
else
{
	if (was_activated == true) // <- Only triggers if previously activated
	{
		if (moved_x != 0) // <- Moves the laser back to its initial position
		{
			var step_x = sign(moved_x) * move_speed;
			x -= step_x; // <- Decrements x position to move back 
			moved_x -= step_x;
		}	
		if (moved_y != 0)  // <- Moves the laser back to its initial position
		{
			var step_y = sign(moved_y) * move_speed;
			y -= step_y; // <- Decrements y to move back
			moved_y -= step_y;
		}
	}
}
// Reset signal for the next frame if linked to pressure plates
is_active = false;