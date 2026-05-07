event_inherited();

scoreAmount = 127;
rotateSpeed = 0.05 * tau;
radius = 45;

targetSpeed = 100;
splitVelocity = 100;

musicValSpecial = 2;

childBlowUp = function()
{
	split(obj_asteroidRedMedium);
}

childHit = function(_bullet)
{
	targetSpeed = 195;
	calculateAcceleration();
}