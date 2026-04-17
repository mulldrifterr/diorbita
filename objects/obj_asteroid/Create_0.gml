// Inherit the parent event
event_inherited();

// const
targetSpeeds = [250, 175, 100];
scoreAmounts = [100, 50, 20];
polygonRadii = [15, 25, 40];
polygonVertices = 10;
polygonMaxFactor = 1.5;

// var
acceleration = 0;
size = 1;
polygon = [];
array_resize(polygon, polygonVertices);

// funcs
init = function(_size = 0, _new = false)
{
	position.x = x;
	position.y = y;
	var positionCentredOrigin = new Vector2(room_width / 2, room_height / 2);
	positionCentredOrigin.subtract(position);
	positionAngle = positionCentredOrigin.get_angle();
	positionLength = positionCentredOrigin.get_length();
	size = _size;
	
	if (_new)
	{
		positionLength = maxDistance + polygonMaxFactor * polygonRadii[size];
	}
	
	maxDistance -= polygonMaxFactor * polygonRadii[size];
	calculateAcceleration();
	
	// Make polygon
	for (var i = 0; i < polygonVertices; ++i)
	{
		var radius = polygonRadii[size] * random_range(1, polygonMaxFactor);
		var angle = tau * i / polygonVertices;
		polygon[i] = Vector2_from_angle(angle, radius);
	}
}

calculateAcceleration = function(_isOutwards = false)
{
	// kinematics: reach target speed at the same time as reaching centre
	// vf^2 = vi^2 + 2ad
	if (_isOutwards)
	{
		acceleration = (sqr(velocityLength)) / (2 * maxDistance);
	}
	else
	{
		acceleration = (sqr(targetSpeeds[size])) / (2 * positionLength);
	}
}

split = function()
{
	if (size > 0)
	{
		var posRot = instance_create_layer(x, y, layer, obj_asteroid);
		var negRot = instance_create_layer(x, y, layer, obj_asteroid);
		
		
		
		instance_destroy(self);
	}
}

// DEBUG
velocityAngle = 0.1 * tau;
init(0);
