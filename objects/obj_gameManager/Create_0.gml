spawnObstacle = function(_obj)
{
	var obstacle = instance_create_layer(0, 0, "Obstacles", _obj);
	obstacle.init(random(tau));
	return obstacle;
}

startGame = function()
{
	instance_destroy(obj_abstractAsteroid);
	instance_destroy(obj_abstractUfo);
	instance_destroy(obj_player);
	
	instance_create_layer(0, 0, "Player", obj_player);
	hudSetupVal = 0;
	playerScore = 0;
	playerFinalScore = 0;
	displayScore = 0;
	playerHealth = playerMaxHealth;
	displayHealth = playerHealth;
	waveN = 0;
	play = true;
	waveTime = 0.0;
	nextObstacleTime = 0.0;
	nextObstacleIdx = 0;
	shotsFired = 0;
	shotsHit = 0;
	drawWin = false;
	difficulty = obj_mainMenuManager.difficultyIdx;
	
	if (tutorialState == TUTORIAL_STATES.FADE)
	{
		tutorialState = TUTORIAL_STATES.START;
	}
	
	obj_musicManager.adaptiveMusicEnabled = true;
}

playerHit = function()
{
	if (playerHealth <= 1)
	{
		playerHealth = 0;
		audio_play_sound(snd_playerDeath, 0, false);
		instance_destroy(obj_abstractBullet);
		instance_destroy(obj_player);
		playerFinalScore = playerScore;
		
		obj_mainMenuManager.actionFrame = global.frameCount;
		obj_mainMenuManager.actionLength = 120;
		obj_mainMenuManager.state = STATES.LOSE;
		
		obj_musicManager.gameExit();
		
		with obj_asteroidRedBase
		{
			hit = false;
		}
	}
	else
	{
		playerHealth -= 1;
		audio_play_sound(snd_playerExplosion, 0, false);
	}
}

playerWin = function()
{
	playerFinalScore = getHealthMult() * getAccuracyMult() * playerScore;
	// Player wins
	obj_mainMenuManager.actionFrame = global.frameCount;
	obj_mainMenuManager.actionLength = 240;
	obj_mainMenuManager.state = STATES.WIN;
	obj_musicManager.gameWin();
	play = false;
}

// BG for main menu:
bgObstacles = [
	obj_asteroidWhiteLarge,
	obj_asteroidWhiteMedium,
	obj_asteroidGreenLarge,
	obj_asteroidGreenMedium,
	obj_ufoWhiteLarge,
	obj_ufoWhiteSmall,
	obj_ufoGreenLarge,
	obj_ufoGreenSmall,
];
bgObstacleCount = 4;
for (i = 0; i < bgObstacleCount; ++i)
{
	spawnObstacle(bgObstacles[random_range(0, array_length(bgObstacles) - 1)]);
}

// Game
playerMaxHealth = 3;
play = false;
waveN = undefined;
playerScore = 0;
playerHealth = 0;
waveTime = 0;
nextObstacleTime = undefined;
nextObstacleIdx = undefined;
playerFinalScore = undefined;
displayScore = 0;
displayHealth = 0;

// Tutorial
tutorialActionFrame = 0;
tutorialActionLength = 0;
tutorialState = TUTORIAL_STATES.NONE;
enum TUTORIAL_STATES {
	NONE,
	FADE,
	START,
	DODGESCENE,
	DODGE,
	DODGEPOST,
	SHOOT,
	FINISH,
};


// Gameplay
difficulty = 0;

difficultyNames = ["orbita", "diorbita", "triorbita"];
playerRecoveryAmnt = [1.0, 0.75, 0.5];

waves = [
[ // orbita
	[ // 0
		{time: 3.0, obj: obj_asteroidWhiteLarge},
	],
	[ // 1
		{time: 1.0, obj: obj_asteroidWhiteLarge},
		{time: 3.0, obj: obj_ufoWhiteLarge},
		{time: 1.0, obj: obj_asteroidWhiteMedium},
	],
	[ // 2
		{time: 1.0, obj: obj_asteroidGreenMedium},
		{time: 12.0, obj: obj_asteroidGreenMedium},
	],
	[ // 3
		{time: 3.0, obj: obj_ufoGreenLarge},
		{time: 3.0, obj: obj_ufoWhiteLarge},
	],
	[ // 4
		{time: 0.0, obj: obj_asteroidWhiteLarge},
		{time: 3.0, obj: obj_asteroidGreenLarge},
	],
], // orbita end
[ // diorbita
	[ // 0
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 0.1, obj: obj_asteroidWhiteLarge},
	],
	[ // 1
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 0.5, obj: obj_asteroidWhiteLarge},
		{time: 2.0, obj: obj_asteroidWhiteLarge},
	],
	[ // 2
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 2.0, obj: obj_ufoWhiteLarge},
	],
	[ // 3
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 0.1, obj: obj_asteroidWhiteLarge},
		{time: 2.0, obj: obj_ufoWhiteLarge},
		{time: 2.0, obj: obj_ufoWhiteSmall},
	],
	[ // 4
		{time: 0.5, obj: obj_ufoWhiteLarge},
		{time: 2.5, obj: obj_ufoWhiteSmall},
		{time: 2.5, obj: obj_ufoWhiteLarge},
		{time: 2.5, obj: obj_asteroidWhiteSmall}, // this is a joke and i think its funny
	],
	[ // 5
		{time: 0.6, obj: obj_asteroidGreenLarge},
	],
	[ // 6
		{time: 0.6, obj: obj_asteroidGreenLarge},
		{time: 0.0, obj: obj_asteroidGreenLarge},
		{time: 0.0, obj: obj_ufoWhiteLarge},
	],
	[ // 7
		{time: 1.0, obj: obj_asteroidWhiteLarge},
		{time: 0.6, obj: obj_asteroidGreenLarge},
		{time: 1.0, obj: obj_asteroidGreenLarge},
		{time: 0.6, obj: obj_asteroidWhiteLarge},
	],
	[ // 8
		{time: 2.0, obj: obj_ufoGreenLarge},
		{time: 2.0, obj: obj_asteroidWhiteLarge},
	],
	[ // 9
		{time: 2.0, obj: obj_ufoGreenSmall},
		{time: 2.0, obj: obj_asteroidGreenLarge},
		{time: 2.0, obj: obj_asteroidGreenLarge},
	],
], // diorbita end
[ // triorbita
	[ // 0
		{time: 2.0, obj: obj_ufoRedLarge},
		{time: 2.0, obj: obj_ufoRedSmall},
		{time: 2.0, obj: obj_asteroidRedLarge},
	],
]];

// HUD
roomCentre = new Vector2(room_width / 2, room_height / 2);

hudSetupVal = 0;
circleColor = make_color_rgb(48,38,77);
drawWin = false;

shotsHit = 0;
shotsFired = 0;

getAccuracy = function()
{
	if (shotsFired == 0)
	{
		return 0;
	}
	
	return shotsHit / shotsFired;
}

getAccuracyMult = function()
{
	if (shotsFired == 0)
	{
		return 1;
	}
	var _x = shotsHit / shotsFired;
	if (_x <= 0.25)
	{
		return 1;
	}
	return 16 * power(_x, 3) - 56/3 * sqr(_x) + 23/3 * _x;
}

getHealthMult = function()
{
	if (playerHealth <= 1.0)
	{
		return 1;
	}
	if (playerHealth >= 3)
	{
		return 1.5;
	}
	return 1.2;
}