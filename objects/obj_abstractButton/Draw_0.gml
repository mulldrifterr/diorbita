draw_set_font(fnt_main);
draw_set_color(hovered ? c_lime : c_white);
draw_text(x, y, text);
draw_set_color(c_white);

image_index = hovered ? 1 : 0;
draw_self();
