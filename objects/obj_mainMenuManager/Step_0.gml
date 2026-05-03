/// @description Tweenings and Game State Handling (NOT gamestate. very different)

++global.frameCount;

if (state == STATES.SPLASH)
{
	if (global.frameCount <= animFinishedFrame)
	{
		t = ease(global.frameCount / animFinishedFrame, -2);
	
		if (global.frameCount % pointEveryFrames == 0)
		{
			//var t = bezier_ease_in_out(frameCount / animFinishedFrame);
			for (i = 0; i < array_length(lines); ++i)
			{
				array_push(lines[i], cubic_bezier(points[4*i], points[4*i+1], points[4*i+2], points[4*i+3], t));
			}
		}
	}
	else if (global.frameCount <= 2 * animFinishedFrame)
	{
		t = ease((global.frameCount - animFinishedFrame) / animFinishedFrame, -2);
		//var t = bezier_ease_in_out((frameCount - animFinishedFrame) / animFinishedFrame, -2);
		scale = glerp(scaleStart, scaleEnd, t);
		position_from_scale();
		visibleRadius = glerp(0, room_height / 2, t);
		amplitude = glerp(0, endAmplitude, t);
	
		with obj_abstractButton
		{
			changePosition(other.t);
		}
		
		if (global.frameCount == 2 * animFinishedFrame)
		{
			state = STATES.MENU;
		}
	}
} else if (state == STATES.QUIT)
{
	window_set_cursor(cr_default);
	t = (global.frameCount - actionFrame) / actionLength;
	
	// Shrink spotlight
	visibleRadius = glerp(room_height / 2, 0, ease(t, 2));
	// Move Buttons
	with obj_abstractButton
	{
		changePosition(1 - ease(other.t, 2));
	}
	// Pause on black screen for 0.2 * actionLength
	if (t >= 1.2)
	{
		// Then quit
		game_end();
	}
} else if (state == STATES.GAMESTART)
{
	window_set_cursor(cr_none);
	t = (global.frameCount - actionFrame) / actionLength;
	// Shrink Spotlight
	visibleRadius = glerp(room_height / 2, 0, ease(2 * t, 2));
	// Move Buttons
	with obj_abstractButton
	{
		changePosition(1 - ease(other.t, 2));
	}
	if (t >= 1)
	{
		draw_title = function() {}; // im crazy. for the record
		lines = [];
		state = STATES.GAME;
		actionFrame = global.frameCount;
		actionLength = 90;
		obj_gameManager.startGame();
	}
} else if (state == STATES.GAME)
{
	t = (global.frameCount - actionFrame) / actionLength;
	// Grow Spotlight
	visibleRadius = glerp(0, room_height / 2, ease(2 * t, -2));
	// gameManager HUD setup
	obj_gameManager.hudSetupVal = t;
} else if (state == STATES.LOSE)
{
	window_set_cursor(cr_default);
	t = (global.frameCount - actionFrame) / actionLength;
	// Return buttons
	with obj_abstractButton
	{
		changePosition(ease(other.t, 2));
	}
	
	if (t >= 1)
	{
		state = STATES.MENU;
	}
} else if (state == STATES.WIN)
{
	t = (global.frameCount - actionFrame) / actionLength;
	obj_gameManager.drawWin = true;
	// you win message
	// difficulty note
	// init score
	// health bonus
	// accuracy bonus
	// anim bonuses
	// final score
	// bring back buttons
	
	with obj_abstractButton
	{
		changePosition(ease(other.t * 4 - 3, 2));
	}
	
	if (t >= 1)
	{
		state = STATES.MENU;
		window_set_cursor(cr_default);
	}
}
