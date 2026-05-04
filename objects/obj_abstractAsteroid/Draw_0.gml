
if (array_length(polygon) != 0)
{
	for (var i = 0; i < polygonVertices; ++i)
	{
		var j = (i + 1 == polygonVertices) ? 0 : i + 1; // Complete the loop
		draw_line(x + polygon[i].x + drawOBO, y + polygon[i].y + drawOBO, x + polygon[j].x + drawOBO, y + polygon[j].y + drawOBO);
	}
}
