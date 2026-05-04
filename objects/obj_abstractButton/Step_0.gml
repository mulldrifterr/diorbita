event_inherited();

var mousePosition = new Vector2(mouse_x, mouse_y);

hovered = point_in_AABB(mousePosition, rect);

if (mouse_check_button_pressed(mb_left) && hovered)
{
	clicked();
}
