// offset for all draw functions.
// draw() is platform dependent: some platforms have the top-left pixel as (0,0), others as (1,1).
// windows = -1
// html = 0
#macro drawOBO -1

function draw_arc(_origin, _radius, _startAngle = 0, _endAngle = tau, _width = 1, _rounded = false, _segments = 16)
{
	var lastPoint = undefined;
	for (i = 0; i <= _segments; ++i)
	{
		var point = Vector2_from_angle(glerp(_startAngle, _endAngle, i / _segments), _radius).add(_origin);
		
		if (_rounded)
		{
			draw_circle(point.x + drawOBO, point.y + drawOBO, _width / 2, false);
		}
		
		if (!is_undefined(lastPoint))
		{
			draw_line_width(point.x + drawOBO, point.y + drawOBO, lastPoint.x + drawOBO, lastPoint.y + drawOBO, _width);
			if (_endAngle - _startAngle == tau || i != _segments || _rounded)
			{
				// full circle or not last point (or ignore)
				draw_circle(point.x + drawOBO, point.y + drawOBO, _width / 2, false);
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
	
	draw_triangle(p1.x + drawOBO, p1.y + drawOBO, p2.x + drawOBO, p2.y + drawOBO, p3.x + drawOBO, p3.y + drawOBO, _outline);
}

draw_set_valign(fa_center);
draw_set_halign(fa_center);
