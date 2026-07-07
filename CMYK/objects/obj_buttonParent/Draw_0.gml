draw_self(); //this shit draw the button sprite

draw_set_font(fnt_menu); //seting the font goes brr
//--Aligning--
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

//where to put the text aligning
draw_text(x,y, button_string);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_colour(c_black);
