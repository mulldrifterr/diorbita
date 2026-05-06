displayScore = glerp(displayScore, playerScore, 1 / 3);
displayHealth = glerp(displayHealth, playerHealth, 0.1);

if (tutorialState != TUTORIAL_STATES.NONE)
{
	var t = (global.frameCount - tutorialActionFrame) / tutorialActionLength;
	if (tutorialState == TUTORIAL_STATES.START)
	{
		tutorialActionFrame = global.frameCount;
		tutorialActionLength = 120;
		tutorialState = TUTORIAL_STATES.DODGESCENE;
		var o = spawnObstacle(obj_asteroidWhiteSmall);
		o.positionAngle = tau / 4;
		o.velocityAngle = 0;
		o.velocityLength = -240;
		o.acceleration = -60;
	}
	else if (tutorialState == TUTORIAL_STATES.DODGESCENE)
	{
		// lock movement, asteroid comes on screen and slows
		global.timeScale = glerp(1/60, 0, ease(t, 0.5));
		if (t >= 1)
		{
			tutorialActionFrame = global.frameCount;
			tutorialActionLength = 60;
			tutorialState = TUTORIAL_STATES.DODGE;
		}
	}
	else if (tutorialState == TUTORIAL_STATES.DODGE)
	{
		// Show l / r arrow keys. lock shooting and asteroid movement
		obj_tutorialInput.visible = true;
		obj_tutorialInput.sprite_index = spr_tutorialDodge;
		obj_tutorialInput.image_alpha = t;
	}
	else if (tutorialState == TUTORIAL_STATES.DODGEPOST)
	{
		global.timeScale = glerp(0, 1/60, ease(t, 2));
		obj_tutorialInput.image_alpha = 1 - t;
		if (t >= 1)
		{
			tutorialState = TUTORIAL_STATES.SHOOT;
			tutorialActionFrame = global.frameCount;
			tutorialActionLength = 60;
		}
	}
	else if (tutorialState == TUTORIAL_STATES.SHOOT)
	{
		// Show space bar.
		obj_tutorialInput.visible = true;
		obj_tutorialInput.image_alpha = t;
		obj_tutorialInput.sprite_index = spr_tutorialShoot;
		if (instance_number(obj_abstractAsteroid) == 0)
		{
			tutorialState = TUTORIAL_STATES.FINISH;
		}
	}
	else if (tutorialState == TUTORIAL_STATES.FINISH)
	{
		obj_tutorialInput.visible = false;
		make_particles(10, layer, roomCentre, 1, 2, 150, 250, 0, pi, 0.7, 0.9, 0.5, 5.0, c_white);
		// Back to main menu
		tutorialState = TUTORIAL_STATES.NONE;
		play = false;
		obj_mainMenuManager.actionFrame = global.frameCount;
		obj_mainMenuManager.actionLength = 120;
		obj_mainMenuManager.state = STATES.LOSE; 
		obj_musicManager.gameExit();
	}
}
else if (play)
{
	waveTime += global.timeScale;
	nextObstacleTime += global.timeScale;
	
	if (nextObstacleIdx < array_length(waves[difficulty][waveN]) && nextObstacleTime >= waves[difficulty][waveN][nextObstacleIdx].time)
	{
		nextObstacleTime -= waves[difficulty][waveN][nextObstacleIdx].time;
		spawnObstacle(waves[difficulty][waveN][nextObstacleIdx].obj);
		++nextObstacleIdx;
	}
	
	// detect empty screen
	var screenClear = instance_number(obj_abstractUfo) == 0 && instance_number(obj_abstractAsteroid) == 0;
	
	if (screenClear)
	{
		if (nextObstacleIdx >= array_length(waves[difficulty][waveN]))
		{
			// Wave over
			if (waveN != array_length(waves[difficulty]) - 1)
			{
				// Game Not Over
				waveN++;
				nextObstacleIdx = 0;
				nextObstacleTime = 0;
		
				// Give player health back
				playerHealth += playerRecoveryAmnt[difficulty];
				if (playerHealth > playerMaxHealth)
				{
					playerHealth = playerMaxHealth;
				}
			}
			else if (obj_mainMenuManager.state != STATES.WIN)
			{
				playerWin();
			}
		}
		else
		{
			// wave not over: speed up next obstacle
			nextObstacleTime = waves[difficulty][waveN][nextObstacleIdx].time;
		}
	}
}
