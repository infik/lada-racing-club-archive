class CTrackKey
{
	float fTime;
	float fKey;
};

#define MAX_TRACK_KEYS 8

class CTrack
{
	int KeysNum;
	CTrackKey Key[MAX_TRACK_KEYS];
};

class PARTICLES_SYSTEM
{
	int nDynamicEmitter;
	int nScaleEmitter;

	int nGravity;
	int nNumberOfParticles;
	int nTextureFramesU;
	int nTextureFramesV;
	
	float fLifeTime;
	float fSize;
	float fEmitterRadius;
	float fEmissionDeltaTime;
	float fSpin;
	
	
	string TechniqueName;
	string TextureName;

	CTrack Track_Alpha;
	CTrack Track_Speed;
	CTrack Track_Scale;

	CTrack Track_EmitterSpeed;
	CTrack Track_EmitterScale;
};
