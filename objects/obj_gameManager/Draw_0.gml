// Lives
//for (i = 0; i < playerLives; ++i)
//{
//	var a = i * tau / 3 + tau / 4;
//	var p = Vector2_from_angle(a, healthDisplaySize).add(roomCentre);
//	draw_equ_triangle(p, healthDisplaySize, a);
//}

if (hudSetupVal == 0)
{
	exit;
}

draw_set_color(circleColor);
draw_set_font(fnt_score);

draw_circle(roomCentre.x + drawOBO, roomCentre.y + drawOBO, 100, true);


var displayAccMult = 1;
var displayHpMult = 1;
var hpT = 0;
if (drawWin)
{
	var animT = obj_mainMenuManager.t * 4 - 1;
	if (obj_mainMenuManager.state != STATES.WIN)
	{
		animT = 50;
	}
	/// You Win!
	var pos = Vector2_from_angle(tau/4, glerp(200 + room_height / 2, 220, ease(animT, -2))).add(roomCentre);
	draw_text_transformed(pos.x + drawOBO, pos.y + drawOBO, "You Win!", 0.5, 0.5, 0);
	
	/// Difficulty
	pos = Vector2_from_angle(tau/4, glerp(200 + room_height / 2, 295, ease(animT - 0.5, -2))).add(roomCentre);
	draw_text_transformed(pos.x + drawOBO, pos.y + drawOBO, difficultyNames[difficulty], 0.25, 0.25, 0);
	
	/// Accuracy
	pos = Vector2_from_angle(tau * 0.5, 275).add(roomCentre);
	var accT = ease(animT - 0.6, -2);
	if (accT > 0)
	{
		draw_arc(pos, 50, tau * 0.25, tau * (0.25 + accT * getAccuracy()), 5, true, 32);
		draw_arc(pos, 50, tau * 0.25, tau * (0.25 + accT), 1, true, 32);
	}
	draw_set_alpha(accT);
	displayAccMult = max(accT * getAccuracyMult(), 1);
	draw_text_transformed(pos.x + drawOBO, pos.y + drawOBO, "x" + string(displayAccMult), 0.2, 0.2, 0);
	
	// crosshair
	for (i=0; i<4; ++i)
	{
		var p1 = Vector2_from_angle(tau * i / 4, 70).add(pos);
		var p2 = Vector2_from_angle(tau * i / 4, 50).add(pos);
		draw_line_width(p1.x + drawOBO, p1.y + drawOBO, p2.x + drawOBO, p2.y + drawOBO, 3);
	}
	
	draw_set_alpha(1);
	
	/// Health
	pos = Vector2_from_angle(0, 275).add(roomCentre);
	hpT = ease(animT - 1.6, -2);
	if (hpT > 0)
	{
		draw_arc(pos, 50, tau * 0.25, tau * (0.25 + hpT * playerHealth / playerMaxHealth), 5, true, 32);
		draw_arc(pos, 50, tau * 0.25, tau * (0.25 + hpT), 1, true, 32);
	}
	draw_set_alpha(hpT);
	displayHpMult = max(hpT * getHealthMult(), 1);
	draw_text_transformed(pos.x + drawOBO, pos.y + drawOBO, "x" + string(displayHpMult), 0.2, 0.2, 0);
	draw_set_alpha(1);
}

if (displayHealth * (1 - hpT) > 0.01)
{
	draw_arc(roomCentre, 100, tau / 4, displayHealth * (1 - hpT) * tau / 3 + tau / 4, 5, false, 32);
}


if (tutorialState == TUTORIAL_STATES.NONE)
{
	var text = string(round(displayScore * displayAccMult * displayHpMult));
	var stringSize = new Vector2(string_width(text), string_height(text));
	var stringScale = sqrt(sqr(100) / (sqr(stringSize.x) + sqr(stringSize.y))) * 2;

	draw_text_transformed(roomCentre.x + drawOBO, roomCentre.y + drawOBO, text, stringScale, stringScale, 0);
}

draw_set_color(c_white);

