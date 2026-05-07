event_inherited();

text = "<";
startMovingTime = 0.6;
startPos = new Vector2(200 + sprite_width, 0).add(endPos);
position = startPos.copy();

clicked = function()
{ 
	if (obj_mainMenuManager.state == STATES.MENU || obj_mainMenuManager.state == STATES.SPLASH)
	{
		obj_mainMenuManager.adjustDifficulty(-1);
	}
}
