//doing the animation of title before menu shows up

intro = 0;
target_y = y;
target_x = x;
target_scale = 0.8;//this will save the original position


//center of the screen
center_x = room_width /2;
center_y = room_height /2;

// the title of the screen will first spawn at the very bottom
x = center_x;
y = room_height + 300;
image_xscale = 1.2;
image_yscale = 1.2;

//hiding the button
instance_deactivate_object(obj_buttonParent);
instance_deactivate_object(obj_marker);

text_timer = 0;
