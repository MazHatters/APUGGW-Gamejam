// Store previous positions to compute tracking deltas
var old_x = x;
var old_y = y;

// Calculate target paths based on active broadcast state
var target_x = xstart;
var target_y = ystart;

if (is_active == true)
{
	target_x = xstart + movex;
	target_y = ystart + movey;
}

// Smoothly interpolate or step toward target positions
x += sign(target_x - x) * min(2, abs(target_x - x));
y += sign(target_y - y) * min(2, abs(target_y - y));

// Record exact pixel movement updates for player and box calculations
moved_x = x - old_x;
moved_y = y - old_y;