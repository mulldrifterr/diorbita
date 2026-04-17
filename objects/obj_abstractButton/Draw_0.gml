draw_set_valign(fa_center);
draw_set_halign(fa_center);
draw_set_font(fnt_main);
draw_text(x, y, text);

image_index = hovered ? 1 : 0;
draw_self();
