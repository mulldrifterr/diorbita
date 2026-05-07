event_inherited();

// abstract
scoreAmount = 400;
rotateSpeed = 0.2 * tau;
radius = 20;

targetSpeed = 225;

musicValSpecial = 14/16;

childBlowUp = function()
{
	instance_destroy(self);
}

childHit = function(_bullet)
{
	targetSpeed = 400;
	calculateAcceleration();
}