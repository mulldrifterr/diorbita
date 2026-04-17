// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

// macros include semicolons in their definitions. for why ? couldn't say
#macro tau 2 * pi
#macro deg_rad_conv_factor pi / 180
#macro line_intersect_struct {position : new Vector2(), linesCross: false, linesCrossWithinGiven: false}


function distance_squared(_x1, _x2, _y1, _y2)
{
	return (_x1 - _x2) * (_x1 - _x2) + (_y1 - _y2) * (_y1 - _y2);
}

function distance(_x1, _x2, _y1, _y2)
{
	return sqrt(distance(_x1, _x2, _y1, _y2));
}

function circle_collision(_x1, _y1, _r1, _x2, _y2, _r2)
{
	// Check distance squared - miniscule optimisation
	return (_x1 - _x2) * (_x1 - _x2) + (_y1 - _y2) * (_y1 - _y2) < (_r1 + _r2) * (_r1 + _r2);
}


function angle_to_x(_radians_angle)
{
	return cos(_radians_angle);
}

function angle_to_y(_radians_angle)
{
	return -sin(_radians_angle);
}

function deg_to_rad(_degrees_angle)
{
	return _degrees_angle * deg_rad_conv_factor;
}

function rad_to_deg(_rad_angle)
{
	return _rad_angle / deg_rad_conv_factor;
}

function Vector2(_x, _y) constructor
{	
	x = _x;
	y = _y;
	
	static add = function(_vec)
	{
		x += _vec.x;
		y += _vec.y;
		return self;
	}
	
	static subtract = function(_vec)
	{
		x -= _vec.x;
		y -= _vec.y;
		return self;
	}
	
	static multiply = function(_scalar)
	{
		x *= _scalar;
		y *= _scalar;
		return self;
	}
	
	static divide = function(_scalar)
	{
		if (_scalar == 0)
		{
			show_debug_message("Attempted div0 - skipping");
			return self;
		}
		x /= _scalar;
		y /= _scalar;
		return self;
	}
	
	static get_length = function()
	{
		return sqrt(x*x + y*y);
	}
	
	static get_length_squared = function()
	{
		return x*x + y*y;
	}
	
	static dot = function(_vec)
	{
		return x*_vec.x + y*_vec.y;
	}
	
	static normalize = function()
	{
		return divide(get_length());;
	}
	
	static limit_length = function(_new_length)
	{
		l = get_length_squared();
		if (l < _new_length)
		{
			return self;
		}
		
		l = _new_length / sqrt(l);
		x *= l;
		y *= l;
		return self;
	}
	
	static get_angle_between = function(_vec)
	{
		return arccos(dot(_vec) / (get_length() * _vec.get_length()));
	}
	
	static get_angle = function()
	{
		return arctan(-y / x);
	}
	
	static copy = function()
	{
		return new Vector2(x, y);
	}
	
	static distance_squared_to = function(_vec)
	{
		return distance_squared(x, _vec.x, y, _vec.y);
	}
	
	static distance_to = function(_vec)
	{
		return distance(x, _vec.x, y, _vec.y);
	}
}

function Vector2_from_angle(_angle_rad, _r = 1)
{
	return new Vector2(cos(_angle_rad), -sin(_angle_rad)).multiply(_r);
}

function p2vec(p, flip_y = false)
{
	return new Vector2(p.x, flip_y ? -p.y : p.y);
}

function Rect2(_origin, _extent) constructor
{
	origin = _origin;
	extent = _extent;
	
	static l = function()
	{
		return origin.x - extent.x;
	}
	static r = function()
	{
		return origin.x + extent.x;
	}
	static t = function()
	{
		return origin.y - extent.y;
	}
	static b = function()
	{
		return origin.y + extent.y;
	}
	
	static tl = function()
	{
		return new Vector2(t(), l());
	}
	static tr = function()
	{
		return new Vector2(t(), r());
	}
	static bl = function()
	{
		return new Vector2(b(), l());
	}
	static br = function()
	{
		return new Vector2(b(), r());
	}
}	


function AABB_collision(_box_a, _box_b)
{
	return !(
		_box_a.l() > _box_b.r() || 
		_box_a.r() < _box_b.l() ||
		_box_a.b() < _box_b.t() ||
		_box_a.t() > _box_b.b() );
}

function circle_AABB_collision(_circle_origin, _circle_radius, _box)
{
	var search_loc = _circle_origin.copy();
	
	// 
	if (search_loc.x < _box.l())
	{
		search_loc.x = _box.l();
	}
	else if (search_loc.x > _box.r())
	{
		search_loc.x = _box.r();
	}
	
	//
	if (search_loc.y < _box.t())
	{
		search_loc.y = _box.t();
	}
	else if (search_loc.y > _box.b())
	{
		search_loc.y = _box.b();
	}
	
	// Collision check via distance squared
	return search_loc.distance_squared_to(_circle_origin) < _circle_radius * _circle_radius;
}

function line_intersection(_line1a, _line1b, _line2a, _line2b)
{
	var rise1 = _line1a.y - _line1b.y;
	var run1 = _line1b.x - _line1a.x;
	
	var rise2 = _line2a.y - _line2b.y;
	var run2 = _line2b.x - _line2a.x;
	
	var determinant = rise1 * run2 - rise2 * rise1;
	
	var line1 = rise1*_line1a.x + run1*_line1a.y;
	var line2 = rise2*_line2a.x + run1*_line2a.y;
	
	var intersection = line_intersect_struct;
	
	if (determinant != 0)
	{
		linesCross = true;
		intersection.x = (run2 * line1 - run1 * line2) / determinant;
		intersection.y = (rise1 * line2 - rise2 * line1) / determinant;
		
		// Given sections intersect if the intersection point's x is within the intersection
		// of the two rectangles created by the four points given
		if (
			intersection.x >= max(min(_line1a.x, _line1b.x), min(_line2a.x, _line2b.x))
			&&
			intersection.x <= min(max(_line1a.x, _line1b.x), max(_line2a.x, _line2b.x)))
		{
			intersection.linesCrossWithinGiven = true;
		}
	}
	
	return intersection;
}

function AABB_line_intersection(_linea, _lineb, _box)
{
	// left
	if (_linea.x < _box.l())
	{
		var box_linea = {x: _box.l(), y: _box.t()};
		var box_lineb = {x: _box.l(), y: _box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// right
	if (_linea.x > _box.r())
	{
		var box_linea = {x: _box.r(), y: _box.t()};
		var box_lineb = {x: _box.r(), y: _box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// top
	if (_linea.y < _box.t())
	{
		var box_linea = {x: _box.r(), y: _box.t()};
		var box_lineb = {x: _box.l(), y: _box.t()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// bottom
	if (_linea.y > _box.b())
	{
		var box_linea = {x: _box.r(), y: _box.b()};
		var box_lineb = {x: _box.l(), y: _box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	
	return line_intersect_struct;
}

function point_in_AABB(_point, _box)
{
	return (
		_point.x > _box.l() &&
		_point.x < _box.r() &&
		_point.y > _box.t() &&
		_point.y < _box.b() );
}


function glerp(a, b, t)
{
	return a + t * (b - a);
}

function point_lerp(p1, p2, t)
{
	return {
		x : glerp(p1.x, p2.x, t),
		y : glerp(p1.y, p2.y, t),
	}
}

function ease(_x, curve)
{
	// https://www.desmos.com/calculator/syvfymnofo (my calc (short for calculator btw (short for by the way btw)))
	// Clamp between 0, 1
	if (_x < 0)
	{
		_x = 0;
	}
	else if (_x > 1)
	{
		_x = 1;
	}
	
	if (curve > 0)
	{
		if (curve < 1)
		{
			return 1 - power(1-_x, 1.0 / curve);
		}
		else
		{
			return power(_x, curve);
		}
	} else if (curve < 0)
	{
		if (_x < 0.5)
		{
			return 0.5 * power(2*_x, -curve);
		}
		else
		{
			return (1 - power(1 - (_x - 0.5) * 2, -curve)) * 0.5 + 0.5;
		}
	}
	return 0;
}

function loopless_bezier_quadratic(points, t)
{
	var segment_count = ceil(array_length(points) - 1 / 2);
	var idx = floor(t % segment_count)
	var pos1 = points[idx];
	var pos2 = points[idx + 1];
	var pos3;
	if (idx + 2 >= array_length(points))
	{
		pos3 = points[idx + 1];
	}
	else
	{
		pos3 = points[idx + 2];
	}
	
	var lerp1 = point_lerp(pos1, pos2, t % 1);
	var lerp2 = point_lerp(pos2, pos3, t % 1);
	
	return point_lerp(lerp1, lerp2, t % 1);
}

function cubic_bezier(_p1, _p2, _p3, _p4, t)
{
	var l1 = point_lerp(_p1, _p2, t);
	var l2 = point_lerp(_p2, _p3, t);
	var l3 = point_lerp(_p3, _p4, t);
	
	return point_lerp(point_lerp(l1, l2, t), point_lerp(l2, l3, t), t);
	
}

function bezier_ease_in_out(t)
{
	return glerp(glerp(0, t, t), glerp(t, 1, t),t);
}

randomise();