switch (colour_type)
{
	case "cyan":
	{
		if (other.is_player_1 == true)
			other.sprite_index = sMouse_idle_cyan;
		else
			other.sprite_index = sRat_idle_cyan;
		other.player_colour = colour_type;
		other.current_colour = colour_type;
		break;
	}
	case "magenta":
	{
		if (other.is_player_1 == true)
			other.sprite_index = sMouse_idle_magenta;
		else
			other.sprite_index = sRat_idle_magenta;
		other.player_colour = colour_type;
		other.current_colour = colour_type;
		break;
	}
	case "yellow":
	{
		if (other.is_player_1 == true)
			other.sprite_index = sMouse_idle_yellow;
		else
			other.sprite_index = sRat_idle_yellow;
		other.player_colour = colour_type;
		other.current_colour = colour_type;
		break;
	}
	case "black":
	{
		if (other.is_player_1 == true)
			other.sprite_index = sMouse_idle_black;
		else
			other.sprite_index = sRat_idle_black;
		other.player_colour = colour_type;
		other.current_colour = colour_type;
		break;
	}
	default:
	{
		other.sprite_index = sFallback;
		other.player_colour = colour_type;
		other.current_colour = colour_type;
	}
}