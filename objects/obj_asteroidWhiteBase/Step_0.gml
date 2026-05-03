if (velocityLength < acceleration * global.timeScale && velocityLength > 0)
{
	// Reached apex
	calculateAcceleration();
}

velocityLength -= acceleration * global.timeScale;

// parent event handles velocity and positioning
event_inherited();

if (wentThroughCentre)
{
	calculateAcceleration(true);
}
