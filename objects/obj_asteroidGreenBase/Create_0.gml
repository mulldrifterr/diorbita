event_inherited();

initialSpeed = random_range(100, 150);
speedMultMin = 1.2;
speedMultMax = 1.3;

hit = function(_bullet)
{
	audio_play_sound(snd_explosion, 0, false);
	_bullet.destroy();
	
	if (_bullet.source.object_index == obj_player.object_index)
	{
		obj_gameManager.playerScore += scoreAmount;
	}
	
	make_particles(10, layer, position, 1, 2, 100, 150, 0, pi, 0.7, 0.9, 0.5, 3.0, c_lime);
	
	childHit();
}
childHit = function() {};

initHook = function()
{
	velocityLength = -initialSpeed;
}

splitHook = function(asteroid)
{
	var speedMult = random_range(speedMultMin, speedMultMax);
	
	if (asteroid.positionLength < 100)
	{
		asteroid.velocityLength = speedMult * velocityLength;
	}
	else
	{
		asteroid.velocityLength = abs(speedMult * velocityLength);
	}
}
