if (other.player_colour == colour_type)
{
	other.x = target_x;
	other.y = target_y;
	audio_play_sound(soTeleport, 1, false, 0.7, 0, random_range(1, 1.5));
}