if (positionLength >= maxDistance + 2 * polygonMaxFactor * radius && velocityLength > 0)
{
	positionAngle += tau / 2;
	velocityLength *= -1;
}

event_inherited();
