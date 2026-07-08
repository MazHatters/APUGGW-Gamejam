
//get input
up_key = keyboard_check_pressed(vk_up);
down_key = keyboard_check_pressed(vk_down);
W_key = keyboard_check_pressed(ord("W"));
S_key = keyboard_check_pressed(ord("S"));
accept_key = keyboard_check_pressed(vk_enter);

//moving through the menu

pos += down_key	- up_key;
pos += S_key - W_key;

if pos >= op_length{pos = 0};
if pos < 0{pos = op_length -1};

//using the option
if accept_key{
	
	switch(pos){
		//new game
		case 0:
			room_goto(tut_1); 
			break;
		
		//this will go to save file (Continue)
		case 1:
			game_end();
			break;
		//Settings
		case 2:
			break;
		//quit
		case 3:
			game_end();
			break;
	}
}