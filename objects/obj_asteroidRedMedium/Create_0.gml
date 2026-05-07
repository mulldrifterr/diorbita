event_inherited();

scoreAmount = 350;
rotateSpeed = 0.15 * tau;
radius = 30;

targetSpeed = 195;
splitVelocity = 100;

musicValSpecial = 6/4;

childBlowUp = function()
{
	split(obj_asteroidRedSmall);
}

childHit = function(_bullet)
{
	targetSpeed = 225;
	calculateAcceleration();
}
