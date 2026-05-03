if (!adaptiveMusicEnabled)
{
	exit;
}

var asteroidBaseMusicVal = 0;
var asteroidSpecialMusicVal = 0;
with obj_abstractAsteroid
{
	asteroidBaseMusicVal += musicVal;
	asteroidSpecialMusicVal += musicValSpecial;
}

var ufoBaseMusicVal = 0;
var ufoSpecialMusicVal = 0;
with obj_abstractUfo
{
	ufoBaseMusicVal += musicVal;
	ufoSpecialMusicVal += musicValSpecial;
}

// Decide target gains for each track
var synth1VolLimit = max(ufoBaseMusicVal / 3, ufoSpecialMusicVal - 2);
var synth2VolLimit = max((ufoBaseMusicVal - 2) / 5, ufoSpecialMusicVal);
var kickVolLimit = max((asteroidBaseMusicVal - 1) / 4, asteroidSpecialMusicVal - 2);
var hihatVolLimit = max((asteroidBaseMusicVal - 3) / 5, asteroidSpecialMusicVal);

// if > 0: lerp from 0.5 -> 1
synth1VolLimit = (synth1VolLimit <= 0) ? 0 : glerp(minGain, 1, synth1VolLimit);
synth2VolLimit = (synth2VolLimit <= 0) ? 0 : glerp(minGain, 1, synth2VolLimit);
kickVolLimit = (kickVolLimit <= 0) ? 0 : glerp(minGain, 1, kickVolLimit);
hihatVolLimit = (hihatVolLimit <= 0) ? 0 : glerp(minGain, 1, hihatVolLimit);

synth1VolLimit = glamp(0, 1, synth1VolLimit);
synth2VolLimit = glamp(0, 1, synth2VolLimit);
kickVolLimit = glamp(0, 1, kickVolLimit);
hihatVolLimit = glamp(0, 1, hihatVolLimit);

// lerp to those values each frame
synth1Vol = glerp(synth1Vol, synth1VolLimit, lerpVal);
synth2Vol = glerp(synth2Vol, synth2VolLimit, lerpVal);
kickVol = glerp(kickVol, kickVolLimit, lerpVal);
hihatVol = glerp(hihatVol, hihatVolLimit, lerpVal);

// Close to 0? make 0
synth1Vol = (synth1Vol < 0.01) ? 0 : synth1Vol;
synth2Vol = (synth2Vol < 0.01) ? 0 : synth2Vol;
kickVol = (kickVol < 0.01) ? 0 : kickVol;
hihatVol = (hihatVol < 0.01) ? 0 : hihatVol;

// adjust gain between this frame and next
audio_sound_gain(synth1Loop, synth1Vol, 1/60);
audio_sound_gain(synth2Loop, synth2Vol, 1/60);
audio_sound_gain(kickLoop, kickVol, 1/60);
audio_sound_gain(hihatLoop, hihatVol, 1/60);
