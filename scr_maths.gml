// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

#macro tau 2 * pi;
#macro deg_rad_conv_factor pi / 180;
#macro line_intersect_struct {position : new Vector2(), linesCross: false, linesCrossWithinGiven: false};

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
		return new Vector2(x + _vec.x, y + _vec.y);
	}
	
	static subtract = function(_vec)
	{
		return new Vector2(x - _vec.x, y - _vec.y);
	}
	
	static multiply = function(_scalar)
	{
		return new Vector2(x * _scalar, y * _scalar);
	}
	
	static divide = function(_scalar)
	{
		if (_scalar == 0)
		{
			show_debug_message("Attempted div0 - skipping");
			return new Vector2(x, y);
		}
		return new Vector2(x / _scalar, y / _scalar);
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
			return;
		}
		
		l = _new_length / sqrt(l);
		return new Vector2(x * l, y * l);
	}
	
	static get_angle_between = function(_vec)
	{
		return arccos(dot(_vec) / (get_length() * _vec.get_length()));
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

function p2vec(p)
{
	return new Vector(p.x, p.y);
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


function AABB_collision(_origin_a, _extent_a, _origin_b, _extent_b)
{
	var a = new Rect2(_origin_a, _extent_a);
	var b = new Rect2(_origin_b, _extent_b);
	
	var a_right_b = a.l() > b.r();
	var a_left_b = a.r() < b.l();
	var a_up_b = a.b() < b.t();
	var a_down_b = a.t() > b.b();
	
	return !(a_right_b || a_left_b || a_up_b || a_down_b)
}

function circle_AABB_collision(_circle_origin, _circle_radius, _box_origin, _box_extent)
{
	var box = new Rect2(_box_origin, _box_extent);
	var search_loc = _circle_origin.copy();
	
	// 
	if (search_loc.x < box.l())
	{
		search_loc.x = box.l();
	}
	else if (search_loc.x > box.r())
	{
		search_loc.x = box.r();
	}
	
	//
	if (search_loc.y < box.t())
	{
		search_loc.y = box.t();
	}
	else if (search_loc.y > box.b())
	{
		search_loc.y = box.b();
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

function AABB_line_intersection(_linea, _lineb, _box_origin, _box_extent)
{
	var box = new Rect2(_box_origin, _box_extent);
	// left
	if (_linea.x < box.l())
	{
		var box_linea = {x: box.l(), y: box.t()};
		var box_lineb = {x: box.l(), y: box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// right
	if (_linea.x > box.r())
	{
		var box_linea = {x: box.r(), y: box.t()};
		var box_lineb = {x: box.r(), y: box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// top
	if (_linea.y < box.t())
	{
		var box_linea = {x: box.r(), y: box.t()};
		var box_lineb = {x: box.l(), y: box.t()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	// bottom
	if (_linea.y > box.b())
	{
		var box_linea = {x: box.r(), y: box.b()};
		var box_lineb = {x: box.l(), y: box.b()};
		
		var intersect = line_intersection(_linea, _lineb, box_linea, box_lineb);
		if (intersect.linesCross && intersect.linesCrossWithinGiven)
		{
			return intersect;
		}
	}
	
	return line_intersect_struct;
}