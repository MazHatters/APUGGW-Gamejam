if (is_colour_switch)
	sprite_index = sColour_switch;
else if (is_button)
	sprite_index = sButton;
else if (is_box)
	sprite_index = sBox;
else if (is_teleporter)
	sprite_index = sTeleporter;
else
	sprite_index = sPlaceholder;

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

image_speed = 0;