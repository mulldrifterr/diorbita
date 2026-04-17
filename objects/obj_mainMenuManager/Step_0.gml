/// @description Insert description here
// You can write your code in this editor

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
	
		with obj_abstractButton
		{
			changePosition(other.t);
		}
		
		if (global.frameCount == 2 * animFinishedFrame)
		{
			state = STATES.MENU;
		}
	}
} else if (state == STATES.MENU)
{
	// Menu stuff. i think this is mostly fine being empty but i'll remove
	// this comment if that ends up not being the case
} else if (state == STATES.QUIT) {
	var _t = (global.frameCount - actionFrame) / actionLength;
	t = ease(_t, 2);
	
	visibleRadius = glerp(room_height / 2, 0, t);
	with obj_abstractButton
	{
		changePosition(1 - other.t);
	}
	
	if (_t >= 1.5)
	{
		game_end();
	}
}
