// Sets the sprites for the corresponding interactable
if (is_colour_switch)
	sprite_index = sColour_switch;
else if (is_button)
	sprite_index = sButton;
else if (is_platform)
	sprite_index = sPlatform;
else if (is_teleporter)
	sprite_index = sTeleporter;
else if (is_laser)
	sprite_index = sLaser;
else if (is_key)
	sprite_index = sKey;
else if (is_exit)
	sprite_index = sExit;
else if (is_box)
	sprite_index = sBox;
else if (is_pressure_plate)
	sprite_index = sPressure_plate;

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
    image_index = 4;

// Preventing from the frames from running
image_speed = 0;

// Initialising coordinates for teleporter
target_x = 0;
target_y = 0;

// Initialising the vars for the doors and lasers to move
movex = 0;		// <- How far the door should move horizontally
movey = 0;		// <- How far the door should move vertically
moved_x = 0;	// <- How far the door has moved horizontally
moved_y = 0;	// <- How far the door has moved vertically
move_speed = 2;	// <- How fast the door should move (how many pixels per frame)

// Initialising IDs for platforms, doors, buttons, pressure plates and lasers
insts_id = 0;
is_active = false;
was_activated = false;

// Collision flag for the box
collide = false;