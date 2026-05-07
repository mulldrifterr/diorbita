position.add(velocity.copy().multiply(global.timeScale));
event_inherited()

// Delete if outside of circle
if (isOutsideCircle())
{
	if (source.id == obj_player.id)
	{
		obj_gameManager.shotsHit--;
	}
	destroy();
}
