draw_set_font(fnt_score);
var jitter = Vector2_from_angle(random(tau), jitterMagnitudes[obj_mainMenuManager.difficultyIdx]);
var text = obj_gameManager.difficultyNames[obj_mainMenuManager.difficultyIdx];
var scale = targetWidths[obj_mainMenuManager.difficultyIdx] / string_width(text);

draw_set_color(colours[obj_mainMenuManager.difficultyIdx]);
draw_text_transformed(x + drawOBO + jitter.x, y + drawOBO + jitter.y, text, scale, scale, 0);
draw_set_color(c_white);
