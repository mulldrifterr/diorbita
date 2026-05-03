// Circle
if (obj_gameManager.playerHealth <= 0)
{
	exit;
}
// Triangle Outline
draw_set_color(obj_mainMenuManager.bgColor);
var p1 = Vector2_from_angle(positionAngle, size + outlineDist).add(position);
var p2 = Vector2_from_angle(positionAngle + tau / 3, size + outlineDist).add(position);
var p3 = Vector2_from_angle(positionAngle - tau / 3, size + outlineDist).add(position);
draw_triangle(p1.x - 1, p1.y - 1, p2.x - 1, p2.y - 1, p3.x - 1, p3.y - 1, false);
draw_set_color(c_white);


// Triangle
if (invincible)
{
	draw_set_alpha(0.5);
}
p1 = Vector2_from_angle(positionAngle, size).add(position);
p2 = Vector2_from_angle(positionAngle + tau / 3, size).add(position);
p3 = Vector2_from_angle(positionAngle - tau / 3, size).add(position);
draw_triangle(p1.x - 1, p1.y - 1, p2.x - 1, p2.y - 1, p3.x - 1, p3.y - 1, false);

// Ammo Display
if (!invincible)
{
	var basePos = Vector2_from_angle(positionAngle + tau / 2, ammoDisplayOffsetV * size).add(position);
	for (i=0; i < array_length(ammoDisplayOffsetsH); ++i)
	{
		if (ammo <= i)
		{
			continue;
		}
		var circlePos = Vector2_from_angle(positionAngle + tau / 4, size * ammoDisplayOffsetsH[i]).add(basePos);
	
		draw_circle(circlePos.x - 1, circlePos.y - 1, size * ammoDisplayRadius, false);
	}
}

// Invincibility Display
if (invincible)
{
	draw_set_alpha(1);
	draw_arc(position, 15, tau / 4, tau / 4 + invincibilityFrames * tau / hitInvincibilityFrames, 4);
}