// the whole shenanigans of the title screen 

if(intro == 0){
	y = lerp(y, center_y,0.01);
	
	//user can skip the title
	if(keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)){
		y = center_y;
		x = center_x;
		intro = 1;
	}
	if(abs(y - center_y) < 2){
		y = center_y;
		intro = 1;
	}
}

else if(intro == 1){
	if(keyboard_check_pressed(vk_anykey)){
		intro = 2;

	}
}

if(intro == 2){
	x = target_x;
	y = target_y;
	image_xscale = target_scale;
	image_yscale = target_scale;
	
			
	//bring the buttons back
	instance_activate_object(obj_buttonParent);
	instance_activate_object(obj_marker);
	
	intro = 3;
}