event_inherited();

positionLength = 100;
positionAngle = tau * 0.25;

angularAccel = tau;
frameIndependentDamp = frame_independent_damping_constant(0.98);

bulletSpeed = 300;
maxAmmo = 3;
ammo = maxAmmo;
ammoDisplayOffsetsH = [-0.5, 0, 0.5];
ammoDisplayOffsetV = 0.8;
ammoDisplayRadius = 0.2;
size = 10;
collisionRadius = size * 0.5; // circle perfectly inside triangle; https://www.desmos.com/calculator/zg1pwkbmkv
bulletStartOffset = 10;
outlineDist = 10;

hitInvincibilityFrames = 90;
invincibilityFrames = 60;
invincible = false;


shoot = function()
{
	if (obj_mainMenuManager.state == STATES.GAME)
	{
		obj_gameManager.shotsFired++;
	}
	--ammo;
	audio_play_sound(snd_shoot, 0, false);
	var bullet = instance_create_layer(x, y, "Obstacles", obj_basicBullet);
	var offset = Vector2_from_angle(positionAngle, bulletStartOffset);
	bullet.position.x = x + offset.x;
	bullet.position.y = y + offset.y;
	bullet.velocity = Vector2_from_angle(positionAngle, bulletSpeed);
	bullet.source = self;
	return bullet;
}
