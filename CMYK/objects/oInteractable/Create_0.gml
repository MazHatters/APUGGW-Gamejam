// Valid inputs for "colour_type" argument CASE SENSITIVE
// cyan
// magenta
// yellow
// black

// Valid inputs for "type" argument CASE SENSITIVE
// colour switch
// button
// platform
// teleporter
// laser
// key
// exit
// box
// pressure plate
// door

// IMPORTANT NOTE
// only colour switch, button, platform, teleporter and box needs a colour type

// Other important notes
// -button, pressure plate, platform, door and laser both needs an inst_id set in creation code to be triggered
// -inst_id must not be 0 if not set to be permanently active
// -if the platform, door or the laser is to be permanently active, set inst_id as 0 and is_active to true

// Sets the sprites for the corresponding interactable
if (type == "colour switch")
	sprite_index = sColour_switch;
else if (type == "button")
	sprite_index = sButton;
else if (type == "platform")
	sprite_index = sPlatform;
else if (type == "teleporter")
	sprite_index = sTeleporter;
else if (type == "laser")
	sprite_index = sLaser;
else if (type == "key")
	sprite_index = sKey;
else if (type == "exit")
	sprite_index = sExit;
else if (type == "box")
	sprite_index = sBox;
else if (type == "pressure plate")
	sprite_index = sPressure_plate;
else if (type == "door")
	sprite_index = sDoor;
else
	sprite_index = sFallback; // <- fallback for invalid sprite type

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
{
	if (sprite_index == sFallback)
		image_index = 1; // <- fallback for invalid colour type and sprite type
	else
		image_index = 4; // <- fallback for invalid colour type
}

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
inst_id = 0;
is_active = false;
was_activated = false;

// Collision flag for the box
collide = false;