/// General
roomCentre = new Vector2(room_width / 2, room_height / 2);
bgColor = make_color_rgb(16,12,28);
backgroundLayerId = layer_background_get_id(layer_get_id("Background"));
layer_background_blend(backgroundLayerId, bgColor);
t = 0;
actionFrame = 0;
actionLength = 0;

// States
enum STATES
{
	SPLASH = 0,
	MENU = 1,
	QUIT = 2,
	GAMESTART = 3,
	GAME = 4,
	WIN = 5,
	LOSE = 6,
	PAUSE = 7,
};

state = 0;

// Globals Setup
global.timeScale = 1/60;
global.frameCount = 0;

/// Title

// point data
points = [
	{x:0.5, y:0},
	{x:0.8, y:0},
	{x:0.935, y:0.495},
	{x:0.94, y:1.444},
	{x:0.5, y:0},
	{x:0.2, y:0},
	{x:0.2, y:0.492},
	{x:0.71, y:0.5},
	{x:1.44, y:0.07},
	{x:1.28, y:0.068},
	{x:1.16, y:0.44},
	{x:1.245, y:0.78},
	{x:1.332, y:0.9},
	{x:1.3094, y:0.841},
	{x:1.232, y:0.8706},
	{x:1.252, y:0.924},
	{x:1.332, y:0.9},
	{x:1.3546, y:0.959},
	{x:1.272, y:0.9774},
	{x:1.252, y:0.924},
	{x:1.737, y:0.456},
	{x:1.494, y:0.453},
	{x:1.425, y:0},
	{x:1.733, y:0.004},
	{x:1.737, y:0.456},
	{x:1.98, y:0.459},
	{x:2.041, y:0.008},
	{x:1.733, y:0.004},
	{x:2.476, y:0.75},
	{x:1.998, y:0.78},
	{x:2.193, y:0.345},
	{x:2.085, y:0.006},
	{x:3, y:0},
	{x:2.768, y:-0.01},
	{x:2.54, y:0.29},
	{x:2.586, y:1.42},
	{x:3, y:0},
	{x:3.232, y:0.01},
	{x:3.303, y:0.494},
	{x:2.79, y:0.497},
	{x:3.4, y:0},
	{x:3.329, y:0.164},
	{x:3.285, y:0.302},
	{x:3.305, y:0.686},
	{x:3.3615, y:0.8},
	{x:3.3625, y:0.718},
	{x:3.2544, y:0.7136},
	{x:3.25, y:0.7995},
	{x:3.3615, y:0.8},
	{x:3.3605, y:0.882},
	{x:3.2456, y:0.8854},
	{x:3.25, y:0.7995},
	{x:3.76, y:1.12},
	{x:3.753, y:0.527},
	{x:3.608, y:0.285},
	{x:3.76, y:0},
	{x:3.564, y:0.796},
	{x:3.757, y:1.016},
	{x:3.828, y:0.593},
	{x:3.974, y:0.742},
	{x:4.025, y:0.109},
	{x:3.749, y:-0.244},
	{x:3.823, y:0.397},
	{x:4.017, y:0.31},
	{x:4.152, y:0.002},
	{x:3.972, y:0.053},
	{x:4.08, y:0.23},
	{x:4.025, y:0.374},
	];
min_x = 0.296;
max_x = 4.152;
max_y = 1.444;

lines = [];
animFinishedFrame = 150;
pointEveryFrames = 8; // seems to have a direct correlation with framerate in the main menu. curious
scaleStart = 300;
scale = scaleStart;
scaleEnd = 75;
titleOutlineWidth = 10;
amplitude = 0;
endAmplitude = 0.075;

for (i = 0; i < array_length(points) / 4; ++i)
{
	array_push(lines, [points[i*4]]);
}

position_from_scale = function()
{
	y = (room_height + 0.7 * max_y * scale) / 2;
	x = (room_width - (max_x - min_x) * scale) / 2 - min_x * scale;
}

draw_title = function(width = 1)
{
	var position = new Vector2(x, y);
	for (i = 0; i < array_length(lines); ++i)
	{
		// Draw stored points
		for (j = 0; j < array_length(lines[i]) - 1; ++j)
		{
			var p1 = position.copy().add(get_point(i, j));
			var p2 = position.copy().add(get_point(i, j+1));
			draw_line_width(p1.x + drawOBO, p1.y + drawOBO, p2.x + drawOBO, p2.y + drawOBO, width);
		}
		
		// Draw to current time on bezier curve
		if (global.frameCount < animFinishedFrame)
		{
			var p1 = position.copy().add(get_point(i, array_length(lines[i]) - 1));
			var p2 = cubic_bezier(points[4*i], points[4*i+1], points[4*i+2], points[4*i+3], t);
			p2 = position.copy().add(point_to_wobbly_point(p2vec(p2, true).multiply(scale), amplitude, global.frameCount / 60));
			draw_line_width(p1.x + drawOBO, p1.y + drawOBO, p2.x + drawOBO, p2.y + drawOBO, width);
		}
		
		// round edges
		if (width > 1)
		{
			// First stored point
			var p = position.copy().add(get_point(i, 0));
			draw_circle(p.x + drawOBO, p.y + drawOBO, width / 2, false);
			// Last stored point
			p = position.copy().add(get_point(i, array_length(lines[i]) - 1));
			draw_circle(p.x + drawOBO, p.y + drawOBO, width / 2, false);
		}
	}
}

point_to_wobbly_point = function(_p, _a, _t)
{
	// this is REALLY SLOW. but whatever
	return {
		x: _p.x + _a * sin(_t + _p.y),
		y: _p.y + _a * sin(_t + _p.x)
		};
}

get_point = function(i, j)
{
	var point = lines[i][j];
	// Animate
	point = point_to_wobbly_point(point, amplitude, global.frameCount / 60);
	// Flip vertically, scale
	return p2vec(point, true).multiply(scale);
}

// Move self and thus title
position_from_scale();

/// Background
visibleRadius = 0.0;
bgSegments = 48; // MUST be div/ 4
outline = true; //debug

/// Difficulty Selection
difficultyIdx = 0;

adjustDifficulty = function(amnt)
{
	difficultyIdx += amnt;
	difficultyIdx = glamp(0, 2, difficultyIdx);
	if (difficultyIdx == 0)
	{
		obj_difficultyButtonDown.visible = false;
	}
	else
	{
		obj_difficultyButtonDown.visible = true;
	}
	
	if (difficultyIdx == 2)
	{
		obj_difficultyButtonUp.visible = false;
	}
	else
	{
		obj_difficultyButtonUp.visible = true;
	}
}

difficultyNamePosition = {x:1224, y:328};
