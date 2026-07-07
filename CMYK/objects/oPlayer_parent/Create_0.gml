// Variables
// is_player_1		<- A boolean flag for wether it is player 1 or player 2
// has_key			<- Boolean that auto triggers if the player touches the key
// player_colour	<- The starting colour for the player, must be set manually in the room, otherwise the default will be white

// Movement params
max_speed = 5;		// <- Max player speed
accel = 0.6;		// <- Player accelaration rate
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

switch (player_colour)
{
	case "cyan":
	{
		current_colour = colour_palette[colour_index.cyan];
		image_index = colour_index.cyan;
		break;
	}
	case "magenta":
	{
		current_colour = colour_palette[colour_index.magenta];
		image_index = colour_index.magenta;
		break;
	}
	case "yellow":
	{
		current_colour = colour_palette[colour_index.yellow];
		image_index = colour_index.yellow;
		break;
	}
	case "black":
	{
		current_colour = colour_palette[colour_index.black];
		image_index = colour_index.black;
		break;
	}
	default:
	{
		current_colour = colour_palette[colour_index.white];
		image_index = colour_index.white;
		break;
	}
}