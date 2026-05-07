position.add(velocity.copy().multiply(global.timeScale));
event_inherited();
if (isOutsideCircle())
{
	// reposition to make roomcentre origin. flip x and y. unreposition
	position.subtract(roomCentre).multiply(-1).add(roomCentre);
}
