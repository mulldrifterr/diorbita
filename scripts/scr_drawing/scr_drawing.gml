function draw_arc(_origin, _radius, _startAngle = 0, _endAngle = tau, _width = 1, _rounded = false, _segments = 16)
{
	var lastPoint = undefined;
	for (i = 0; i <= _segments; ++i)
	{
		var point = Vector2_from_angle(glerp(_startAngle, _endAngle, i / _segments), _radius).add(_origin);
		
		if (_rounded)
		{
			draw_circle(point.x - 1, point.y - 1, _width / 2, false);
		}
		
		if (!is_undefined(lastPoint))
		{
			draw_line_width(point.x - 1, point.y - 1, lastPoint.x - 1, lastPoint.y - 1, _width);
			if (_endAngle - _startAngle == tau || i != _segments || _rounded)
			{
				// full circle or not last point (or ignore)
				// fix little gaps between lines
				draw_circle(point.x - 1, point.y - 1, _width / 2, false);
			}
		}
		
		lastPoint = point;
	}
}


function draw_equ_triangle(_origin, _radius, _rotation = tau / 4, _outline = false)
{
	var p1 = Vector2_from_angle(_rotation, _radius).add(_origin);
	var p2 = Vector2_from_angle(_rotation + tau / 3, _radius).add(_origin);
	var p3 = Vector2_from_angle(_rotation - tau / 3, _radius).add(_origin);
	
	draw_triangle(p1.x - 1, p1.y - 1, p2.x - 1, p2.y - 1, p3.x - 1, p3.y - 1, _outline);
}

