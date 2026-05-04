event_inherited();

hpMax = 3;

scoreAmount = 0;
velocityAngle = 0;
scale = 0;
musicVal = 0;

bulletSpeed = 450;
cooldown = 2;

hit = function(_bullet)
{
	_bullet.destroy();
	
	hp--;
	
	if (hp == 0)
	{
		make_particles(40, layer, position, 1, 2, 200, 300, 0, pi, 0.7, 0.9, 0.5, 3.0, c_white, tau);
		audio_play_sound(snd_explosion, 0, false);
		if (_bullet.source.object_index == obj_player.object_index)
		{
			obj_gameManager.playerScore += scoreAmount;
		}
		instance_destroy(self);
	}
	
	childHit(_bullet);
}

childHit = function(_bullet) {}
