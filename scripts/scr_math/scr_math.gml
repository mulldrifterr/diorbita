#macro tau 2 * pi
#macro deg_rad_conv_factor pi / 180
#macro line_intersect_struct {position : new Vector2(), altPosition: new Vector2(), linesCross: false, linesCrossWithinGiven: false}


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

function Vector2(_x = 0, _y = 0) constructor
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
	
	static rotate = function(_angle)
	{
		return apply_rotation_matrix(self, construct_rotation_matrix(_angle));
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
	
	var determinant = rise1 * run2 - rise2 * run1;
	
	var line1 = rise1*_line1a.x + run1*_line1a.y;
	var line2 = rise2*_line2a.x + run2*_line2a.y;
	
	var intersection = line_intersect_struct;
	
	if (determinant != 0)
	{
		intersection.linesCross = true;
		intersection.position.x = (run2 * line1 - run1 * line2) / determinant;
		intersection.position.y = (rise1 * line2 - rise2 * line1) / determinant;
		
		// Given sections intersect if the intersection point's x is within the intersection
		// of the two rectangles created by the four points given
		if (
			intersection.position.x >= max(min(_line1a.x, _line1b.x), min(_line2a.x, _line2b.x))
			&&
			intersection.position.x <= min(max(_line1a.x, _line1b.x), max(_line2a.x, _line2b.x)))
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

function glamp(_min, _max, val)
{
	if (val < _min)
	{
		return _min;
	}
	
	if (val > _max)
	{
		return _max;
	}
	
	return val;
}

function point_lerp(p1, p2, t)
{
	return {
		x : glerp(p1.x, p2.x, t),
		y : glerp(p1.y, p2.y, t),
	}
}

function frame_independent_damping_constant(dampingPerFrame, frameRate = 60) 
{
	return exp(ln(1 / dampingPerFrame) * -frameRate);
}

function apply_damp(a, b, delta, s)
{
	return glerp(b, a, power(s, delta));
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


// https://mathworld.wolfram.com/Circle-LineIntersection.html
function circle_line_intersection(_pointA, _pointB, _circleOrigin, _circleRadius)
{
	// points relative to circle origin
	// a - b gives b -> a
	var _pa = _pointA.copy().subtract(_circleOrigin);
	var _pb = _pointB.copy().subtract(_circleOrigin);
	
	var out = line_intersect_struct;
	var dxy = _pb.copy().subtract(_pa);
	var dr2 = dxy.get_length_squared();
	var D = _pa.x * _pb.y - _pb.x * _pa.y;
	
	var discriminant = sqr(_circleRadius) * dr2 - sqr(D);
	if (discriminant < 0)
	{
		return out;
	}
	
	out.linesCross = true;
	var xLHS = D * dxy.y / dr2;
	var yLHS = -D * dxy.x / dr2;
	var xRHS = 0;
	var yRHS = 0;
	if (discriminant == 0)
	{
		out.position.x = xLHS;
		out.position.y = yLHS;
		out.position.add(_circleOrigin);
	}
	else
	{
		xRHS = sign(dxy.y) * dxy.x * sqrt(discriminant) / dr2;
		yRHS = abs(dxy.y) * sqrt(discriminant) / dr2;
		
		var p1 = new Vector2(xLHS + xRHS, yLHS + yRHS);
		var p2 = new Vector2(xLHS - xRHS, yLHS - yRHS);
		
		var p1SegmentCheck = p1.x < max(_pa.x, _pb.x) and p1.x > min(_pa.x, _pb.x);
		var p2SegmentCheck = p2.x < max(_pa.x, _pb.x) and p2.x > min(_pa.x, _pb.x);
		var p1Closer = p1.distance_squared_to(_pa) < p2.distance_squared_to(_pa);
		
		// magical
		if ((p1SegmentCheck && !p2SegmentCheck) || (p1SegmentCheck && p1Closer) || (!p2SegmentCheck && p1Closer))
		{
			out.position = p1;
			out.altPosition = p2;
		}
		else
		{
			out.position = p2;
			out.altPosition = p1;
		}
		
		out.position.add(_circleOrigin);
		out.altPosition.add(_circleOrigin);
		
		out.linesCrossWithinGiven = p1SegmentCheck || p2SegmentCheck;
	}
	
	return out;
}

// https://mathworld.wolfram.com/RotationMatrix.html
function construct_rotation_matrix(_theta)
{
	var s = sin(_theta);
	var c = cos(_theta);
	// deviates from normal by a factor of [1, -1, -1, 1] b/c -y is up in gml
	return [c, s, -s, c];
}

function apply_rotation_matrix(_vec, _mx)
{
	var _x = _vec.x * _mx[0] - _vec.y * _mx[1];
	var _y = _vec.x * _mx[2] - _vec.y * _mx[3];
	_vec.x = _x;
	_vec.y = _y;
	return _vec;
}

function point_in_polygon(_point, _polygon)
{
	// segment from point to right
	var rayA = _point;
	var rayB = new Vector2(room_width, 0);
	rayB.add(rayA);
	
	var intersections = 0;
	
	for (i = 0; i < array_length(_polygon); ++i)
	{
		var j = (i == array_length(_polygon) - 1) ? 0 : i + 1;
		
		if (line_intersection(rayA, rayB, _polygon[i], _polygon[j]).linesCrossWithinGiven)
		{
			intersections++;
		}
	}
	
	// if odd, inside polygon
	return (intersections % 2 != 0);
}

// Set up random
randomise();