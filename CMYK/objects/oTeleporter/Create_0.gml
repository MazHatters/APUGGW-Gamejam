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
	sprite_index = sFallback; // <- Fallback for invalid input
image_speed = 0;