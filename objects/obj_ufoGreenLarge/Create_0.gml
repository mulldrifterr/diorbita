event_inherited();

scoreAmount = 800;
velocityAngle = 0.06 * tau;
scale = 60;
musicValSpecial = 1;

bulletStartOffset = 0.4 * scale + 2;

hpMax = 5;

cooldownTimeout = function()
{
	var b = spawnBullet(obj_loopingBullet);
	b.velocity.add(Vector2_from_angle(random(tau), bulletSpeed * 0.1));
	array_push(bullets, b);
	if (array_length(bullets) < 4)
	{
		cooldown = random_range(0.1, 0.4);
	}
	else
	{
		cooldown = -1;
	}
}
