// Movement params
max_speed = 7;		// <- Max player speed
accel = 0.7;		// <- Player accelaration rate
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

// Setting control binds to null first
right = false;
left = false;
jump = false;
interact = false;

// Setting unique player colours
colour_palette = ["cyan", "magenta", "yellow", "black", "white"];
enum colour_index
{
	cyan,
	magenta,
	yellow,
	black,
	white
}
player_colour = colour_palette[colour_index.white];
image_index = colour_index.white;
image_speed = 0;
