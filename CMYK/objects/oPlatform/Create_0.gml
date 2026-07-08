moved_x = 0;	// <- How far the door has moved horizontally
moved_y = 0;	// <- How far the door has moved vertically
move_speed = 2;	// <- How fast the door should move (how many pixels per frame)

// Activation flag
is_active = false;

// Sets the corresponding colours
if (colour_type == "cyan")
    image_index = 0;
else if (colour_type == "magenta")
    image_index = 1;
else if (colour_type == "yellow")
    image_index = 2;
else if (colour_type == "black")
    image_index = 3;
else
	sprite_index = sFallback;
image_speed = 0;