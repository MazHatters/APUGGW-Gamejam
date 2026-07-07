var _buttons =[ 
    [obj_NewGame, obj_Continue],
    [obj_settings, obj_quit]
];

var _target = _buttons[row][column];

//it will correlate the marker with the target that is hovering

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
    with (_target) {
        event_perform(ev_mouse, ev_left_press);
    }
}

// handling the input 
if(keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) row = 0;
if(keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) row = 1;
if(keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"))) column = 0;
if(keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) column = 1;



// making the marker move to that selected buttons
var _target_x = _target.x - 40;
var _target_y = _target.y - 120;

x = lerp(x, _target_x, 0.2);
y = lerp(y, _target_y, 0.2) + (sin(current_time / 200) * 5); // adding the marker bobbing