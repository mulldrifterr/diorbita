// this is pretty hacky i'll be the first to admit
event_inherited();

startMovingTime = 0.6;
startPos = new Vector2(300 + sprite_width, 0).add(endPos);
position = startPos.copy();

targetWidths = [160,200,240];

jitterMagnitudes = [0, 0.1, 0.5];

colours = [c_white, c_lime, c_red];