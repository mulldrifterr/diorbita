position.add(velocity.copy().multiply(global.timeScale));
event_inherited();

// Collision
var coll = false;
var collidingObject = undefined;
with obj_abstractAsteroid
{
	coll = circle_collision(other.position.x, other.position.y, other.radius, x, y, radius * polygonMaxFactor);
	
	if (coll)
	{
		collidingObject = self;
		break;
	}
}

if (!coll)
{
	with obj_abstractUfo
	{
		coll = other.source.id != self.id && point_in_polygon(other.position, collisionPolygon);
	
		if (coll)
		{
			collidingObject = self;
			break;
		}
	}
}

if (coll)
{
	collidingObject.hit(self);
}
