//--------------------------------------------------------------------------------------
// Post effect texture (v-buffer + z-buffer)
//--------------------------------------------------------------------------------------

texture		EffectMap
<	
	string UIName = "EffectMap";
>;

sampler2D	sampEffect = sampler_state
{
	Texture = <EffectMap>;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};

float3 vViewVel;
