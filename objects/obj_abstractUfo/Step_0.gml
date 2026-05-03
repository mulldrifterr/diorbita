t += global.timeScale;
cooldown -= global.timeScale;
if (cooldown <= 0 && cooldown + global.timeScale > 0 && obj_gameManager.playerHealth > 0)
{
	var pre = cooldown;
	cooldownTimeout();
	cooldown += pre;
}

positionAngle += velocityAngle * global.timeScale;

if (t <= entryTime)
{
	positionLength = lerp(startDistance, maxDistance, ease(t / entryTime, 0.5));
}
else
{
	positionLength = (cos(osc2Freq * (t - entryTime) * tau) - 1) * osc2Amp + maxDistance;
}

event_inherited();

position.add(Vector2_from_angle(oscFreq * t * tau, oscAmp));
x = position.x;
y = position.y;

imageRotation = positionAngle + tau / 4;

for (i = 0; i < array_length(collisionPolygonBase); ++i)
{
	collisionPolygon[i] = p2vec(collisionPolygonBase[i]).multiply(scale).rotate(positionAngle + tau / 4).add(position);
}
