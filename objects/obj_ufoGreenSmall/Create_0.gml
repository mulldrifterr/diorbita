event_inherited();

scoreAmount = 1500;
velocityAngle = 0.02 * tau;
scale = 35;
musicValSpecial = 1.5;

bulletStartOffset = 0.4 * scale + 2;
hpMax = 3;

cooldownTimeout = function()
{
	var b = spawnBullet(obj_loopingBullet);
	b.velocity.add(Vector2_from_angle(random(tau), bulletSpeed * 0.2));
	array_push(bullets, b);
	if (array_length(bullets) < 6)
	{
		cooldown = random_range(0.5, 1.2);
	}
	else
	{
		cooldown = -1;
	}
}
