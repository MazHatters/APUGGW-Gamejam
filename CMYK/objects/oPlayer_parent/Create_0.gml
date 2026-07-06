// Movement params
max_speed = 4;		// <- Max player speed
accel = 0.3;		// <- Player accelaration rate
friction_val = 0.4;	// <- How much you want the player to slow down when you stop moving
grav = 0.3;			// <- Gravity 
jump_vel = -6.5;

// Vectors
hsp = 0;			// <- For the player to move horizontally
vsp = 0;			// <- For the player to move vertically

// Coyote timing
coyote_duration = 9;	// <- How long the player has to allow them to input a jump after leaving the ground
coyote_timer = 0;		// <- The timer 

// Setting player sprites and controls
if (is_player_1 == true)
	sprite_index = sPlayer1;
else
	sprite_index = sPlayer2;
image_speed = 0;
// Setting control binds to null first
right = false;
left = false;
jump = false;
interact = false;

// Setting player starting colour
colour_palette = ["cyan", "magenta", "yellow", "black", "white"];
enum colour_index
{
	cyan,
	magenta,
	yellow,
	black,
	white // <- fallback colour
}

if (starting_colour == "cyan")
{
	player_colour = colour_palette[colour_index.cyan];
	image_index = colour_index.cyan;
}
else if (starting_colour == "magenta")
{
	player_colour = colour_palette[colour_index.magenta];
	image_index = colour_index.magenta;
}
else if (starting_colour == "yellow")
{
	player_colour = colour_palette[colour_index.yellow];
	image_index = colour_index.yellow;
}
else if (starting_colour == "black")
{
	player_colour = colour_palette[colour_index.black];
	image_index = colour_index.black;
}
