if (array_length(polygon) != 0)
{
	for (var i = 0; i < polygonVertices; ++i)
	{
		var j = (i + 1 == polygonVertices) ? 0 : i + 1; // Complete the loop
		draw_line(x + polygon[i].x, y + polygon[i].y, x + polygon[j].x, y + polygon[j].y);
	}
}

//draw_circle(x, y, polygonRadii[size], 1); // draw real hitbox
