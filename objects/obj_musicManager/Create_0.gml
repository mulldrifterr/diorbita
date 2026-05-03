noteLoop = audio_play_sound(snd_noteLoop, 127, true);
chordLoop = audio_play_sound(snd_chordLoop, 127, true, 0);
synth1Loop = audio_play_sound(snd_synth1Loop, 127, true, 0);
synth2Loop = audio_play_sound(snd_synth2Loop, 127, true, 0);
kickLoop = audio_play_sound(snd_kickLoop, 127, true, 0);
hihatLoop = audio_play_sound(snd_hihatLoop, 127, true, 0);

synth1Vol = 0;
synth2Vol = 0;
kickVol = 0;
hihatVol = 0;

lerpVal = 0.03;
minGain = 0.5;
// Game running at fixed frame rate; don't need to adjust

adaptiveMusicEnabled = false; // never set to false

gameStart = function()
{
	audio_sound_gain(chordLoop, 1, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(noteLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	synth1Vol = 0;
	synth2Vol = 0;
	kickVol = 0;
	hihatVol = 0;
}

gameExit = function()
{
	audio_sound_gain(chordLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(noteLoop, 1, obj_mainMenuManager.actionLength / 60 * 1000);
	adaptiveMusicEnabled = false;
}

appExit = function()
{
	audio_sound_gain(noteLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(chordLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(synth1Loop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(synth2Loop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(kickLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(hihatLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
}

gameWin = function()
{
	audio_sound_gain(chordLoop, 0, obj_mainMenuManager.actionLength / 60 * 1000);
	audio_sound_gain(noteLoop, 1, obj_mainMenuManager.actionLength / 60 * 1000);
}