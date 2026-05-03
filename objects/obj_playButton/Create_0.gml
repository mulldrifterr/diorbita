event_inherited();

text = "play";
startMovingTime = 0.25;

clicked = function()
{
	if (obj_mainMenuManager.state == STATES.MENU || obj_mainMenuManager.state == STATES.SPLASH)
	{
		obj_mainMenuManager.actionFrame = global.frameCount;
		obj_mainMenuManager.actionLength = 60;
		obj_mainMenuManager.state = STATES.GAMESTART;
		obj_musicManager.gameStart();
	}
}
