event_inherited();

hovered = false;
size = new Vector2(sprite_width, sprite_height).divide(2);
endPos = new Vector2(x,y);

startPos = new Vector2(-100 - sprite_width, 0).add(endPos);
rect = new Rect2(endPos, size);
depth = -11 // in front of title
position = startPos.copy();

changePosition = function(_t)
{
	var t = (_t > startMovingTime) ? (_t - startMovingTime) / (1 - startMovingTime) : 0;
	var pos = point_lerp(startPos, endPos, ease(t, -2));
	
	position = pos;
}


// abstract
startMovingTime = 0;
text = "abc123";
clicked = function() {};
