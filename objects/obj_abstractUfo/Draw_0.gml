var mx = construct_rotation_matrix(imageRotation);

// Sprite
for (i = 0; i < array_length(sprite); ++i)
{
	for (j = 0; j + 1 < array_length(sprite[i]); ++j)
	{
		var p1 = p2vec(sprite[i][j], true).multiply(scale);
		var p2 = p2vec(sprite[i][j + 1], true).multiply(scale);
		
		apply_rotation_matrix(p1, mx);
		apply_rotation_matrix(p2, mx);
		
		draw_line(x + p1.x - 1, y + p1.y - 1, x + p2.x - 1, y + p2.y - 1);
	}
}

//// Collision (DEBUG)
//for (i = 0; i < array_length(collisionPolygonBase); ++i)
//{
//	var j = (i == array_length(collisionPolygonBase) - 1) ? 0 : i + 1;
	
//	draw_line(collisionPolygon[i].x, collisionPolygon[i].y, collisionPolygon[j].x, collisionPolygon[j].y);
	
//}

// HP display
for (i = 0; i < hp; ++i)
{
	var p = new Vector2(scale * ((i + 0.5) / hpMax - 0.5), 0);
	apply_rotation_matrix(p, mx);
	
	draw_circle(x + p.x - 1, y + p.y - 1, scale / 20, false);
}
