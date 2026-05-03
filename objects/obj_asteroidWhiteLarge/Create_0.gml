event_inherited();

scoreAmount = 20;
rotateSpeed = 0.01 * tau;
radius = 40;

targetSpeed = 100;
splitVelocity = 100;

musicVal = 1;

childHit = function(_bullet)
{
	split(obj_asteroidWhiteMedium);
}
