event_inherited();

scoreAmount = 200;
velocityAngle = 0.04 * tau;
scale = 60;
musicVal = 1;

bulletStartOffset = 0.4 * scale + 2;

cooldownTimeout = function()
{
	spawnBullet();
	cooldown = 1;
}