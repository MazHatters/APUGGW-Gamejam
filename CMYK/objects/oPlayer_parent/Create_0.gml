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

switch (player_colour)
{
	case "cyan":
	{
		if (is_player_1 == true)
			sprite_index = sMouse_idle_cyan;
		else
			sprite_index = sRat_idle_cyan;
		current_colour = "cyan";
		break;
	}
	case "magenta":
	{
		if (is_player_1 == true)
			sprite_index = sMouse_idle_magenta;
		else
			sprite_index = sRat_idle_magenta;
		current_colour = "magenta";
		break;
	}
	case "yellow":
	{
		if (is_player_1 == true)
			sprite_index = sMouse_idle_yellow;
		else
			sprite_index = sRat_idle_yellow;
		current_colour = "yellow";
		break;
	}
	case "black":
	{
		if (is_player_1 == true)
			sprite_index = sMouse_idle_black;
		else
			sprite_index = sRat_idle_black;
		current_colour = "black";
		break;
	}
	default:
	{
		if (is_player_1 == true)
			sprite_index = sPlayer1;
		else
			sprite_index = sPlayer2;
		current_colour = "invalid";
		break;
	}
}

// Method function for step event state machine
update_player_sprite = function(_state)
{
	switch (player_colour)
	{
		case "cyan":
		{
			current_colour = "cyan";
			if (_state == "idle")
			{
				if (is_player_1 == true) sprite_index = sMouse_idle_cyan;
				else sprite_index = sRat_idle_cyan;
			}
			else if (_state == "walk")
			{
				if (is_player_1 == true) sprite_index = sMouse_walk_cyan;
				else sprite_index = sRat_walk_cyan;
			}
			else if (_state == "jump")
			{
				if (is_player_1 == true) sprite_index = sMouse_jump_cyan;
				else sprite_index = sRat_jump_cyan;
			}
			break;
		}
		case "magenta":
		{
			current_colour = "magenta";
			if (_state == "idle")
			{
				if (is_player_1 == true) sprite_index = sMouse_idle_magenta;
				else sprite_index = sRat_idle_magenta;
			}
			else if (_state == "walk")
			{
				if (is_player_1 == true) sprite_index = sMouse_walk_magenta;
				else sprite_index = sRat_walk_magenta;
			}
			else if (_state == "jump")
			{
				if (is_player_1 == true) sprite_index = sMouse_jump_magenta;
				else sprite_index = sRat_jump_magenta;
			}
			break;
		}
		case "yellow":
		{
			current_colour = "yellow";
			if (_state == "idle")
			{
				if (is_player_1 == true) sprite_index = sMouse_idle_yellow;
				else sprite_index = sRat_idle_yellow;
			}
			else if (_state == "walk")
			{
				if (is_player_1 == true) sprite_index = sMouse_walk_yellow;
				else sprite_index = sRat_walk_yellow;
			}
			else if (_state == "jump")
			{
				if (is_player_1 == true) sprite_index = sMouse_jump_yellow;
				else sprite_index = sRat_jump_yellow;
			}
			break;
		}
		case "black":
		{
			current_colour = "black";
			if (_state == "idle")
			{
				if (is_player_1 == true) sprite_index = sMouse_idle_black;
				else sprite_index = sRat_idle_black;
			}
			else if (_state == "walk")
			{
				if (is_player_1 == true) sprite_index = sMouse_walk_black;
				else sprite_index = sRat_walk_black;
			}
			else if (_state == "jump")
			{
				if (is_player_1 == true) sprite_index = sMouse_jump_black;
				else sprite_index = sRat_jump_black;
			}
			break;
		}
		default:
		{
			current_colour = "white";
			if (_state == "idle")
			{
				if (is_player_1 == true) sprite_index = sMouse_idle_default;
				else sprite_index = sRat_idle_default;
			}
			else if (_state == "walk")
			{
				if (is_player_1 == true) sprite_index = sMouse_walk_default;
				else sprite_index = sRat_walk_default;
			}
			else if (_state == "jump")
			{
				if (is_player_1 == true) sprite_index = sMouse_jump_default;
				else sprite_index = sRat_jump_default;
			}
			break;
		}
	}
}

// Engine configuration
state = "idle";
facing = 1;
image_speed = 1;