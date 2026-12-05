#include "classes.h"

PARTICLES_SYSTEM ParticleSystem;
PARTICLES_SYSTEM PSDynamicEmitter;

void InitParticles()
{
	PSDynamicEmitter.nDynamicEmitter = 0;
	ParticleSystem.nNumberOfParticles = 6;
	ParticleSystem.fSize = 0.01;
	ParticleSystem.fEmitterRadius = 0.5;
	ParticleSystem.fSpin = 1.0;

	ParticleSystem.fLifeTime = 8.0;
	ParticleSystem.nTextureFramesU = 1;
	ParticleSystem.nTextureFramesV = 1;
	ParticleSystem.fEmissionDeltaTime = 0.0;

	ParticleSystem.TextureName = "resources\\smoke1.tga";
	//ParticleSystem.TextureName = "resources\\checker.tga";
	ParticleSystem.TechniqueName = "particles";


	ParticleSystem.Track_Alpha.KeysNum = 2;
	ParticleSystem.Track_Alpha.Key[0].fTime = 0.0;
	ParticleSystem.Track_Alpha.Key[0].fKey = 1.0;

	ParticleSystem.Track_Alpha.Key[1].fTime = ParticleSystem.fLifeTime;
	ParticleSystem.Track_Alpha.Key[1].fKey = 0.0;


	ParticleSystem.Track_Speed.KeysNum = 3;
	ParticleSystem.Track_Speed.Key[0].fTime = 0.0;
	ParticleSystem.Track_Speed.Key[0].fKey = 50.0;
	
	ParticleSystem.Track_Speed.Key[1].fTime = 0.2;
	ParticleSystem.Track_Speed.Key[1].fKey = 50.0;

	ParticleSystem.Track_Speed.Key[2].fTime = 0.5;
	ParticleSystem.Track_Speed.Key[2].fKey = 0.0;


	ParticleSystem.Track_Scale.KeysNum = 2;
	ParticleSystem.Track_Scale.Key[0].fTime = 0.1;
	ParticleSystem.Track_Scale.Key[0].fKey = 30.0;
	ParticleSystem.Track_Scale.Key[1].fTime = ParticleSystem.fLifeTime;
	ParticleSystem.Track_Scale.Key[1].fKey = 35.0;

//---------------------------------------------------------------------------------------------

	PSDynamicEmitter.nDynamicEmitter = 1;
	PSDynamicEmitter.nGravity = 1;
	PSDynamicEmitter.nScaleEmitter = 1;

	PSDynamicEmitter.nNumberOfParticles = 24;
	PSDynamicEmitter.fSize = 0.0015;
	PSDynamicEmitter.fEmitterRadius = 0.0;
	PSDynamicEmitter.fSpin = 1.0;

	PSDynamicEmitter.fLifeTime = 4.0;
	PSDynamicEmitter.nTextureFramesU = 1;
	PSDynamicEmitter.nTextureFramesV = 1;
	PSDynamicEmitter.fEmissionDeltaTime = 0.025;

	PSDynamicEmitter.TextureName = "resources\\smoke1.tga";
	//PSDynamicEmitter.TextureName = "resources\\checker.tga";
	PSDynamicEmitter.TechniqueName = "particles";


	PSDynamicEmitter.Track_Alpha.KeysNum = 2;
	PSDynamicEmitter.Track_Alpha.Key[0].fTime = 0.20;
	PSDynamicEmitter.Track_Alpha.Key[0].fKey = 1.0;

	PSDynamicEmitter.Track_Alpha.Key[1].fTime = PSDynamicEmitter.fLifeTime;
	PSDynamicEmitter.Track_Alpha.Key[1].fKey = 0.0;

	PSDynamicEmitter.Track_Speed.KeysNum = 1;
	PSDynamicEmitter.Track_Speed.Key[0].fTime = 0.0;
	PSDynamicEmitter.Track_Speed.Key[0].fKey = 0.0;

/*
	PSDynamicEmitter.Track_Speed.KeysNum = 3;
	PSDynamicEmitter.Track_Speed.Key[0].fTime = 0.0;
	PSDynamicEmitter.Track_Speed.Key[0].fKey = 50.0;
	
	PSDynamicEmitter.Track_Speed.Key[1].fTime = 0.2;
	PSDynamicEmitter.Track_Speed.Key[1].fKey = 50.0;

	PSDynamicEmitter.Track_Speed.Key[2].fTime = 0.5;
	PSDynamicEmitter.Track_Speed.Key[2].fKey = 0.0;

*/
	PSDynamicEmitter.Track_Scale.KeysNum = 2;
	PSDynamicEmitter.Track_Scale.Key[0].fTime = 0.1;
	PSDynamicEmitter.Track_Scale.Key[0].fKey = 15.0;
	PSDynamicEmitter.Track_Scale.Key[1].fTime = PSDynamicEmitter.fLifeTime;
	PSDynamicEmitter.Track_Scale.Key[1].fKey = 25.0;


	PSDynamicEmitter.Track_EmitterSpeed.KeysNum = 3;
	PSDynamicEmitter.Track_EmitterSpeed.Key[0].fTime = 0.0;
	PSDynamicEmitter.Track_EmitterSpeed.Key[0].fKey = 200.0;
	
	PSDynamicEmitter.Track_EmitterSpeed.Key[1].fTime = 0.2;
	PSDynamicEmitter.Track_EmitterSpeed.Key[1].fKey = 200.0;

	PSDynamicEmitter.Track_EmitterSpeed.Key[2].fTime = 7.0;
	PSDynamicEmitter.Track_EmitterSpeed.Key[2].fKey = 60.0;



	PSDynamicEmitter.Track_EmitterScale.KeysNum = 2;
	PSDynamicEmitter.Track_EmitterScale.Key[0].fTime = 0.0;
	PSDynamicEmitter.Track_EmitterScale.Key[0].fKey = 1.0;
	PSDynamicEmitter.Track_EmitterScale.Key[1].fTime = PSDynamicEmitter.fEmissionDeltaTime * PSDynamicEmitter.nNumberOfParticles;
	PSDynamicEmitter.Track_EmitterScale.Key[1].fKey = 0.1;

	
}