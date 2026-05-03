event_inherited();

text = "?";
startMovingTime = 0.9;
startPos = new Vector2(100 + sprite_width, 0).add(endPos);
x = startPos.x;
y = startPos.y;

clicked = function()
{
	if (obj_mainMenuManager.state == STATES.MENU || obj_mainMenuManager.state == STATES.SPLASH)
	{
		obj_mainMenuManager.actionFrame = global.frameCount;
		obj_mainMenuManager.actionLength = 60;
		obj_mainMenuManager.state = STATES.GAMESTART;
		obj_gameManager.tutorialState = TUTORIAL_STATES.FADE;
		obj_musicManager.gameStart();
	}
}
