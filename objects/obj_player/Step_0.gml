// Movement
var left = keyboard_check(vk_left) || keyboard_check(ord("A")) || keyboard_check(vk_down) || keyboard_check(ord("S"));
var right = keyboard_check(vk_right) || keyboard_check(ord("D")) || keyboard_check(vk_up) || keyboard_check(ord("W"));
var dir = left - right;
if (obj_gameManager.tutorialState != TUTORIAL_STATES.NONE && obj_gameManager.tutorialState != TUTORIAL_STATES.DODGE && obj_gameManager.tutorialState != TUTORIAL_STATES.DODGEPOST && obj_gameManager.tutorialState != TUTORIAL_STATES.SHOOT)
{
	dir = 0;
}

if (obj_gameManager.tutorialState == TUTORIAL_STATES.DODGE)
{
	if (dir != 0)
	{
		obj_gameManager.tutorialState = TUTORIAL_STATES.DODGEPOST;
		obj_gameManager.tutorialActionFrame = global.frameCount;
		obj_gameManager.tutorialActionLength = 15;
	}
	velocityAngle = dir * angularAccel / 60;
}
else
{
	velocityAngle += dir * angularAccel * global.timeScale;
}

velocityAngle *= power(frameIndependentDamp, global.timeScale);

event_inherited();

// Collision
if (invincible)
{
	invincibilityFrames--;
	if (invincibilityFrames == 0)
	{
		// Exit invincibility
		ammo = maxAmmo;
		invincible = false;
	}
}
else // not invincible
{
	var playerHit = false;
	// With asteroids
	with obj_abstractAsteroid
	{
		if (playerHit)
		{
			break;
		}
		if (circle_collision(x, y, radius * (1 + (polygonMaxFactor - 1) / 2), other.x, other.y, other.collisionRadius))
		{
			playerHit = true;
		}
	}
	
	// With bullets
	with obj_abstractBullet
	{
		if (playerHit)
		{
			break;
		}
		if (circle_collision(x, y, collisionRadius, other.x, other.y, other.collisionRadius))
		{
			destroy();
			playerHit = true;
		}
	}
	
	// hit ?
	if (playerHit)
	{
		invincible = true;
		invincibilityFrames = hitInvincibilityFrames;
		obj_gameManager.playerHit();
		if (obj_gameManager.playerHealth <= 0)
		{
			make_particles(40, layer, position, 1, 2, 200, 300, 0, pi, 0.7, 0.9, 0.5, 3.0, c_white);
			invincibilityFrames = -1;
		}
	}
}

if (ammo > maxAmmo)
{
	ammo = maxAmmo;
}

// Shoot
if (obj_gameManager.tutorialState == TUTORIAL_STATES.NONE || obj_gameManager.tutorialState == TUTORIAL_STATES.SHOOT)
{
	if (!invincible && (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) && ammo > 0)
	{
		shoot();
	}
}
