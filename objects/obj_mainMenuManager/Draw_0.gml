/// Title Outline
if (state == STATES.SPLASH || state == STATES.QUIT || state == STATES.MENU)
{
	draw_set_color(bgColor);
	draw_title(titleOutlineWidth);	
}

// Title behind spotlight
if (state == STATES.QUIT || state == STATES.GAMESTART)
{
	draw_set_color(c_white);
	draw_title();
}

/// Background
draw_set_color(c_black);
if (visibleRadius > 0)
{
	// Inner circle / spotlight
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
		
		draw_triangle(p1.x + drawOBO, p1.y + drawOBO, p2.x + drawOBO, p2.y + drawOBO, corner.x + drawOBO, corner.y + drawOBO, outline);
	}
	
	// Outer triangles
	
	// Right
	var central = Vector2_from_angle(0, visibleRadius).add(roomCentre);
	draw_triangle(central.x + drawOBO, central.y + drawOBO, room_width + drawOBO, drawOBO, room_width + drawOBO, room_height + drawOBO, outline);
	// Top
	central = Vector2_from_angle(tau * 0.25, visibleRadius).add(roomCentre);
	draw_triangle(central.x + drawOBO, central.y + drawOBO, drawOBO, drawOBO, room_width + drawOBO, drawOBO, outline);
	// Left
	central = Vector2_from_angle(tau * 0.5, visibleRadius).add(roomCentre);
	draw_triangle(central.x + drawOBO, central.y + drawOBO, drawOBO, drawOBO, drawOBO, room_height + drawOBO, outline);
	// Bottom
	central = Vector2_from_angle(tau * 0.75, visibleRadius).add(roomCentre);
	draw_triangle(central.x + drawOBO, central.y + drawOBO, drawOBO, room_height + drawOBO, room_width + drawOBO, room_height + drawOBO, outline);
} else 
{
	draw_rectangle(-1, -1, room_width + 1, room_height + 1, false);
}
draw_set_color(c_white);

/// Title in front of spotlight
if (state == STATES.SPLASH || state == STATES.MENU)
{
	draw_title();
}
