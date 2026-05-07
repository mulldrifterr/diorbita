event_inherited();

// abstract
scoreAmount = 0;
rotateSpeed = 0;
radius = 0;
targetSpeed = 0;

giveScore = false;
isHit = false;

hit = function(_bullet)
{	
	_bullet.destroy();	
	audio_play_sound(snd_deflect, 0, false);
	
	if (!isHit)
	{
		if (_bullet.source.id == obj_player.id)
		{
			giveScore = true;
		}
		isHit = true;
	}
	else
	{
		// bullet missed
		if (_bullet.source.id == obj_player.id)
		{
			obj_gameManager.shotsHit--;
		}
	}
	
	childHit();
}

blowUp = function()
{
	make_particles(10, layer, position, 1, 2, 100, 150, 0, pi, 0.7, 0.9, 0.5, 3.0, c_red);
	audio_play_sound(snd_explosion, 0, false);
	childBlowUp();
}

childBlowUp = function() {};
