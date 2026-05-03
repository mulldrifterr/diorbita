// Correct angular velocity for new radius (disabled)
// velocityAngle *= positionLength / (positionLength + velocityLength * dt);

// Velocity
positionLength += velocityLength * global.timeScale;
positionAngle += velocityAngle * global.timeScale;

wentThroughCentre = positionLength < 0;

if (wentThroughCentre)
{
	// Through Centre
	positionLength *= -1;
	positionAngle += 0.5 * tau;
	velocityLength *= -1;
	//velocityAngle *= -1;
}

// clamp angle between 0 -> tau
if (positionAngle < 0)
{
	positionAngle += tau;
}
else if (positionAngle > tau)
{
	positionAngle -= tau;
}

position = Vector2_from_angle(positionAngle, positionLength).add(new Vector2(room_width / 2.0, room_height / 2.0));

event_inherited();
