event_inherited();

scoreAmount = 175;
rotateSpeed = 0.15 * tau;
radius = 15;

musicValSpecial = 7/16;

childHit = function(_bullet)
{
	instance_destroy(self);
}
