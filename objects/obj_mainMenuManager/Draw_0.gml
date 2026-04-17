/// Title Outline
if (state == STATES.SPLASH || state == STATES.QUIT || state == STATES.MENU)
{
	draw_set_color(bgColor);
	draw_title(titleOutlineWidth);	
}

if (state == STATES.QUIT || state == STATES.GAMESTART)
{
	draw_set_color(c_white);
	draw_title();
}

/// Background
if (visibleRadius > 0)
{
	draw_set_color(outline ? c_white : c_black); // DEBUG
	// Inner circle
	for (i = 0; i < bgSegments; ++i)
	{
		var p1 = Vector2_from_angle(i / bgSegments * tau, visibleRadius);
		var p2 = Vector2_from_angle((i + 1) / bgSegments * tau, visibleRadius);
		
		var corner;
		if (i < bgSegments / 4)
		{
			corner = new Vector2(room_width, 0);
		}
		else if (i < 2 * bgSegments / 4)
		{
			corner = new Vector2(0, 0);
		}
		else if (i < 3 * bgSegments / 4)
		{
			corner = new Vector2(0, room_height);
		}
		else
		{
			corner = new Vector2(room_width, room_height);
		}
		p1.add(roomCentre);
		p2.add(roomCentre);
		
		draw_triangle(p1.x - 1, p1.y - 1, p2.x - 1, p2.y - 1, corner.x - 1, corner.y - 1, outline);
	}
	
	// Outer triangles
	
	// Right
	var central = Vector2_from_angle(0, visibleRadius).add(roomCentre);
	draw_triangle(central.x - 1, central.y - 1, room_width - 1, -1, room_width - 1, room_height - 1, outline);
	// Top
	central = Vector2_from_angle(tau * 0.25, visibleRadius).add(roomCentre);
	draw_triangle(central.x - 1, central.y - 1, -1, -1, room_width - 1, -1, outline);
	// Left
	central = Vector2_from_angle(tau * 0.5, visibleRadius).add(roomCentre);
	draw_triangle(central.x - 1, central.y - 1, -1, -1, -1, room_height - 1, outline);
	// Bottom
	central = Vector2_from_angle(tau * 0.75, visibleRadius).add(roomCentre);
	draw_triangle(central.x - 1, central.y - 1, -1, room_height - 1, room_width - 1, room_height - 1, outline);
} else 
{
	draw_set_color(c_black);
	draw_rectangle(0, 0, room_width, room_height, false);
}

/// Title
if (state == STATES.SPLASH || state == STATES.MENU)
{
	draw_set_color(c_white);
	draw_title();
}

draw_text(x, y, "testing texting 123");