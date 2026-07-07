// Movement params
max_speed = 5;		// <- Max player speed
accel = 0.6;		// <- Player acceleration rate
friction_val = 0.4;	// <- Slow down rate
grav = 0.3;			// <- Gravity 
jump_vel = -6.5;

// Vectors
hsp = 0;			// <- Horizontal speed
vsp = 0;			// <- Vertical speed

// Coyote timing
coyote_duration = 9;
coyote_timer = 0;	

// Setting control binds to null first
right = false;
left = false;
jump = false;
interact = false;

// State Machine Initialization
state = "idle";
facing = 1; // 1 = Right, -1 = Left

// Establish text formatting patterns for dynamic sprite lookups
character_prefix = (is_player_1 == true) ? "sMouse_" : "sRat_";

// Fix: If the Variable Definition string is empty, force it to fallback to a valid color string name
if (player_colour == "") 
	player_colour = "cyan"; // Set this to your preferred default weapon/character tint color

// Unlock the animation engine frames so walking loops play out
image_speed = 1;