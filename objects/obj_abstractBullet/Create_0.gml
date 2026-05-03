event_inherited();
velocity = new Vector2(0,0);
radius = 2;
collisionRadius = 4;
screenCentre = new Vector2(room_width / 2, room_height / 2);
source = undefined;

destroy = function()
{
	if (source.id == obj_player.id)
	{
		obj_gameManager.shotsHit++;
		obj_player.ammo++;
	}
	instance_destroy(self);
}

isOutsideCircle = function()
{
	return position.distance_squared_to(screenCentre) > sqr(room_height / 2);
}