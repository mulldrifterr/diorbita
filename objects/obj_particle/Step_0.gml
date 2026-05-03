lifetime -= global.timeScale;
t = 1 - (lifetime / lifetimeTotal);
velocity.multiply(power(damping, global.timeScale));
position.add(velocity.copy().multiply(global.timeScale));
event_inherited();

image_yscale = startingScale * (1 - ease(t, scaleEaseCurve));
image_xscale = image_yscale;

if (lifetime < 0)
{
	instance_destroy(self);
}
