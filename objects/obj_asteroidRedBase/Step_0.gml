event_inherited();

if (isHit && wentThroughCentre)
{
	if (giveScore)
	{
		obj_gameManager.playerScore += scoreAmount;
	}
	
	blowUp();
}

if (isHit && global.frameCount % 3 == 0)
{
	make_particles(1, layer, position, 0.3, 0.5, 40, 60, -positionAngle, tau * 0.1, 1, 1, 0.5, 3.0, c_red);
}
