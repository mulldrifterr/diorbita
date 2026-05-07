event_inherited();

scoreAmount = 100;
rotateSpeed = 0.15 * tau;
radius = 15;

targetSpeed = 220;

musicVal = 1;

childHit = function(_bullet)
{
	instance_destroy(self);
}
