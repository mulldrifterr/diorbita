event_inherited();

text = "quit";
startMovingTime = 0.5;

clicked = function()
{
	if (obj_mainMenuManager.state == STATES.MENU || obj_mainMenuManager.state == STATES.SPLASH)
	{
		obj_mainMenuManager.actionFrame = global.frameCount;
		obj_mainMenuManager.actionLength = 60;
		obj_mainMenuManager.state = STATES.QUIT;
		obj_musicManager.appExit();
	}
}
