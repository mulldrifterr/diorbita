event_inherited();

scoreAmount = 0;
velocityAngle = 0;
scale = 0;
musicValSpecial = 0;

bulletSpeed = 300;

cooldown = 2;
gap = 50;

bullets = [];

hit = function(_bullet)
{
	_bullet.destroy();
	
	hp--;
	
	if (hp == 0)
	{
		make_particles(40, layer, position, 1, 2, 200, 300, 0, pi, 0.7, 0.9, 0.5, 3.0, c_lime, tau);
		audio_play_sound(snd_explosion, 0, false);
		if (_bullet.source.object_index == obj_player.object_index)
		{
			obj_gameManager.playerScore += scoreAmount;
		}
		resetBullets();
		instance_destroy(self);
	}
	
	childHit(_bullet);
}

resetBullets = function()
{
	for (k = 0; k < array_length(bullets); ++k)
	{
		// particles, destroy
		make_particles(5, layer, bullets[k].position, 1, 2, 50, 75, 0, pi, 0.7, 0.9, 0.5, 3.0, c_lime);
		
		instance_destroy(bullets[k]);
	}
	bullets = [];
	cooldown = 1;
}

resetBullet = function(_bullet)
{
	for (k = 0; k < array_length(bullets); ++k)
	{
		if (bullets[k].id == _bullet.id)
		{
			make_particles(5, layer, bullets[k].position, 1, 2, 50, 75, 0, pi, 0.7, 0.9, 0.5, 3.0, c_lime);
			instance_destroy(bullets[k]);
			array_delete(bullets, k, 1);
			break;
		}
	}
	
	cooldown = 1;
}

childHit = function(_bullet) {}
