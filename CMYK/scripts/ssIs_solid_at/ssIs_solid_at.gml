function is_solid_at(_x, _y)
{
	// 1. Check standard walls
	if (place_meeting(_x, _y, oWall)) return true;
	
	// 2. Check interactables
	var _inst = instance_place(_x, _y, oInteractable);
	if (_inst != noone)
	{
		// Doors act exactly like walls if active
		if (_inst.type == "door" && _inst.is_active == true) return true;
		
		// Boxes are solid
		if (_inst.type == "box") return true;
		
		// Platforms are solid ONLY if active and color matches
		if (_inst.type == "platform" && _inst.is_active == true && _inst.colour_type == player_colour) return true;
	}
	
	return false;
}