event_inherited();

hpMax = 1;
cooldown = -1;

scoreAmount = 0;
velocityAngle = 0;
scale = 0;
musicVal = 0;
bulletCount = 0;
bulletLifetime = 0;

hit = function(_bullet)
{
	_bullet.destroy();
	
	make_particles(40, layer, position, 1, 2, 200, 300, 0, pi, 0.7, 0.9, 0.5, 3.0, c_red, tau);
	audio_play_sound(snd_explosion, 0, false);
	if (_bullet.source.id == obj_player.id)
	{
		obj_gameManager.playerScore += scoreAmount;
	}
	
	for (var i = 0; i < bulletCount; ++i)
	{
		var b = spawnBullet(obj_arcBullet);
		b.lifetime = bulletLifetime + random_range(-0.1, 0.1);

		b.targetAngle = positionAngle + tau / bulletCount * (i - (bulletCount - 1) / 2);
		b.targetDistance = obj_player.positionLength;

		b.startAngle = positionAngle;
		b.startDistance = positionLength;
	}
	
	instance_destroy(self);
}
