event_inherited();

scoreAmount = 600;
velocityAngle = (random(1) < 0.5 ? 1 : -1) * 0.03 * tau;
scale = 40;
musicVal = 1.8;

bulletStartOffset = 0.4 * scale;

cooldownTimeout = function()
{
	spawnBullet();
	cooldown = 2;
}
