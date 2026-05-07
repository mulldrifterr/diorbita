aliveTime += global.timeScale;

position = Vector2_from_angle(
	glerp(startAngle, targetAngle, aliveTime / lifetime),
	glerp(startDistance, targetDistance, aliveTime / lifetime)
	).add(roomCentre);

event_inherited();

if (aliveTime >= lifetime)
{
	make_particles(10, layer, position, 1, 2, 100, 150, 0, pi, 0.7, 0.9, 0.5, 3.0, c_red);
	instance_destroy(self);
}
