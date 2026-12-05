//--------------------------------------------------------------------------------------
// Lightmap Parameters
//--------------------------------------------------------------------------------------
texture	LightMapRGB
<	
	string UIName = "LightMap";
>;

texture	LightMapL16
<	
	string UIName = "LightMapL16";
>;

sampler2D	sampLightmap = sampler_state
{
	Texture = <LightMapRGB>;
	MaxAnisotropy = 16;
	MagFilter = ANISOTROPIC;
	MinFilter = ANISOTROPIC;
	MipFilter = LINEAR;
};

sampler2D	sampLightmapL16 = sampler_state
{
	Texture = <LightMapL16>;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};

