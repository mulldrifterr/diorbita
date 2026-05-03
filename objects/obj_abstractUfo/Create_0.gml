event_inherited();

imageRotation = 0;
sprite = [
	[ // Body Rectangle
		{x: -0.5, y: -0.125},
		{x: -0.5, y: 0.125},
		{x: 0.5, y: 0.125},
		{x: 0.5, y: -0.125},
		{x: -0.5, y: -0.125},
	],
	[ // Bottom trapezoid
		{x: -0.35, y: -0.125},
		{x: -0.15, y: -0.275},
		{x: 0.15, y: -0.275},
		{x: 0.35, y: -0.125},
	],
	[ // Top Trapezoid
		{x: -0.35, y: 0.125},
		{x: -0.15, y: 0.275},
		{x: 0.15, y: 0.275},
		{x: 0.35, y: 0.125},
	],
	[ // Pilot hatch
		{x: -0.15, y: 0.275},
		{x: -0.1, y: 0.45},
		{x: 0.1, y: 0.45},
		{x: 0.15, y: 0.275},
	],
];
collisionPolygonBase = [
	{x: -0.35, y: 0.125},
	{x: -0.15, y: 0.275},
	{x: 0.15, y: 0.275},
	{x: 0.35, y: 0.125},
	{x: 0.5, y: 0.125},
	{x: 0.5, y: -0.125},
	{x: -0.5, y: -0.125},
	{x: -0.5, y: 0.125},
]
collisionPolygon = [];
array_resize(collisionPolygon, array_length(collisionPolygonBase));

hp = 0;

spriteHeight = 0.45;
gap = 10; // px between top of ufo and edge of spotlight
startDistance = 0;

init = function(_angle, _length = undefined)
{
	positionAngle = _angle;
	position = Vector2_from_angle(_angle, _length);
	x = position.x;
	y = position.y;
	hp = hpMax;
	
	if (is_undefined(_length))
	{
		positionLength = maxDistance + spriteHeight * scale;
	}
	else
	{
		positionLength = _length;
	}
	startDistance = positionLength;
	
	maxDistance -= spriteHeight * scale + gap;
	
	initHook();
}

bulletStartOffset = 0;
bulletSpeed = 0;
spawnBullet = function(_obj = obj_basicBullet)
{
	var offset = Vector2_from_angle(positionAngle, -bulletStartOffset);
	var bullet = instance_create_layer(x + offset.x, y + offset.y, layer, _obj);
	bullet.position.x = bullet.x;
	bullet.position.y = bullet.y;
	bullet.velocity = Vector2_from_angle(positionAngle, -bulletSpeed);
	bullet.source = self;
	return bullet;
}

cooldown = 0;
// for animation
t = 0;
oscFreq = 1/3;
oscAmp = 5;
entryTime = 1;
osc2Freq = 1/5;
osc2Amp = 30;

// abstract vars
musicVal = 0;
musicValSpecial = 0;

scoreAmount = 0;
scale = 0;
hpMax = 0;
velocityAngle = 0;

hit = function(_bullet) {}
initHook = function() {}
cooldownTimeout = function() {}
