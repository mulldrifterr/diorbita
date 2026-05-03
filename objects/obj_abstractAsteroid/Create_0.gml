event_inherited();

musicVal = 0;
musicValSpecial = 0;

scoreAmount = 0;
rotateSpeed = 0;

radius = 0;
splitVelocity = undefined;

polygonMaxFactor = 1.5;
polygonVertices = 10;
polygon = [];
array_resize(polygon, polygonVertices);

hit = function(_bullet) {} // abstract
initHook = function() {} // abstract
splitHook = function(asteroid) {} // abstract

init = function(_angle, _length = undefined)
{
	positionAngle = _angle;
	positionLength = _length;
	position = Vector2_from_angle(_angle, _length);
	x = position.x;
	y = position.y;
	
	velocityAngle = rotateSpeed * random_range(-1, 1);
	
	if (is_undefined(_length))
	{
		positionLength = maxDistance + polygonMaxFactor * radius;
	}
	
	maxDistance -= polygonMaxFactor * radius;
	
	// Make polygon
	for (var i = 0; i < polygonVertices; ++i)
	{
		var _radius = radius * random_range(1, polygonMaxFactor);
		var _a = tau * i / polygonVertices;
		polygon[i] = Vector2_from_angle(_a, _radius);
	}
	
	initHook();
}

split = function(_obj, _count = 2)
{
	for (i = 0; i < _count; ++i)
	{
		var asteroid = instance_create_layer(position.x, position.y, layer, _obj);
		asteroid.init(positionAngle, positionLength);
		asteroid.velocityLength = splitVelocity;
		
		splitHook(asteroid);
	}
	instance_destroy(self);
}
