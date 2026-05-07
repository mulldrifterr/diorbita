function make_particles(count, _layer, _position, _lifetimeMin = 1, _lifetimeMax = 1, _angSpeedMin = 0, _angSpeedMax = 0, _angle = 0, _spread = 0, _dampingMin = 1, _dampingMax = 1, _scaleEaseVal=0, _startingScale=1, _color=c_white, _rotationSpeed=0)
{
	var particles = [];
	array_resize(particles, count);
	
	for (i = 0; i < count; ++i)
	{
		particles[i] = instance_create_layer(_position.x, _position.y, _layer, obj_particle);
		particles[i].position = _position.copy();
		particles[i].damping = frame_independent_damping_constant(random_range(_dampingMin, _dampingMax));
		particles[i].velocity = Vector2_from_angle(_angle + random_range(-_spread, _spread), random_range(_angSpeedMin, _angSpeedMax));
		particles[i].lifetime = random_range(_lifetimeMin, _lifetimeMax);
		particles[i].lifetimeTotal = particles[i].lifetime;
		particles[i].scaleEaseCurve = _scaleEaseVal;
		particles[i].startingScale = _startingScale;
		particles[i].rotationSpeed = random(_rotationSpeed) * irandom_range(-1, 1);
		particles[i].image_xscale = _startingScale;
		particles[i].image_yscale = _startingScale;
		particles[i].image_blend = _color;
		
	}
	
	return particles;
}