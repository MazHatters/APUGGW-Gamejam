//this is so that there is the "press any key "text shit.

draw_self();

if(intro == 1){
	text_timer += 0.05;
	var _alpha = abs(sin(text_timer));
	
	draw_set_alpha(_alpha);
	draw_set_halign(fa_center);
	draw_set_colour(c_black); 
	
	draw_text(x,y + 150,"Press any key to start!");
	
	draw_set_alpha(1);
}