event_inherited();

// abstract
scoreAmount = 0;
rotateSpeed = 0;
radius = 0;

targetSpeed = 0;

hit = function(_bullet)
{
	audio_play_sound(snd_explosion, 0, false);
	_bullet.destroy();
	
	if (_bullet.source.object_index == obj_player.object_index)
	{
		obj_gameManager.playerScore += scoreAmount;
	}
	
	
	make_particles(10, layer, position, 1, 2, 100, 150, 0, pi, 0.7, 0.9, 0.5, 3.0, c_white);
	
	childHit();
}
childHit = function() {};


// not abstract
calculateAcceleration = function(_isOutwards = false)
{
	// kinematics: reach target speed at the same time as reaching centre
	// vf^2 = vi^2 + 2ad
	if (_isOutwards)
	{
		acceleration = sqr(velocityLength) / (2 * maxDistance);
	}
	else
	{
		var spd = targetSpeed * (1 + random(speedRandomFactor));
		acceleration = sqr(spd) / (2 * positionLength);
	}
}

speedRandomFactor = 0.33;
acceleration = 0;

initHook = function()
{
	calculateAcceleration();
}

splitHook = function(asteroid)
{
	if (positionLength <= obj_player.positionLength)
	{
		asteroid.acceleration = acceleration;
		asteroid.velocityLength = velocityLength;
	}
}
