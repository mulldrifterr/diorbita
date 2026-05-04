lifetime -= global.timeScale;
t = 1 - (lifetime / lifetimeTotal);

// damp
velocity.multiply(power(damping, global.timeScale));
// add velocity
position.add(velocity.copy().multiply(global.timeScale));

// set position
event_inherited();

image_yscale = startingScale * (1 - ease(t, scaleEaseCurve));
image_xscale = image_yscale;
image_angle += rotationSpeed * global.timeScale;

if (lifetime < 0)
{
	instance_destroy(self);
}
