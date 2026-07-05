// Movement params
max_speed = 7;
accel = 0.7;
friction_val = 0.4;
grav = 0.3;
jump_vel = -6.5;

// Vectors
hsp = 0;
vsp = 0;

// Coyote timing
coyote_duration = 9;
coyote_timer = 0;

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
colour_switch = false;

// Setting unique player colours
if (is_player_1 == true)
	colour_palette = ["cyan", "magenta"];
else
	colour_palette = ["yellow", "black"];

colour_index = 0;
current_colour = colour_palette[colour_index];