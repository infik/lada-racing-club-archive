//--------------------------------------------------------------------------------------
// Scene data
//--------------------------------------------------------------------------------------

float4x4	View    : VIEW;
float4x4	ViewI   : VIEWI;
float4x4	ViewIT  : VIEWIT;
float4x4	ViewProj: VIEWPROJECTION;
float4x4	World   : WORLD;
float4x4	WorldI  : WORLDI;
float4x4	WorldIT : WORLDIT;

//--------------------------------------------------------------------------------------
// Global lighting info
//--------------------------------------------------------------------------------------
float3		vSunDirection = {0, 0.7071, -0.7071};
float3		vSunColor = {1, 1, 1};

//--------------------------------------------------------------------------------------
// Common objects parameters
//--------------------------------------------------------------------------------------
float4	ObjectColor
<
    string UIName = "ObjectColor";
> = {1.0f, 1.0f, 1.0f, 1.0f};

//--------------------------------------------------------------------------------------
// Object maps Parameters
//--------------------------------------------------------------------------------------
texture		DiffuseMap
<	
	string UIName = "DiffuseMap";
>;

sampler2D	sampDiffuse = sampler_state
{
	Texture = <DiffuseMap>;
//	MaxMipLevel = 0;
//	MaxAnisotropy = 16;
//	MagFilter = ANISOTROPIC;
//	MinFilter = ANISOTROPIC;
//	MipFilter = POINT;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};

texture		EnvMap
<	
	string UIName = "EnvMap";
>;

samplerCUBE	sampEnvmap = sampler_state
{
	Texture = <EnvMap>;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};

//--------------------------------------------------------------------------------------
// Common interface
//--------------------------------------------------------------------------------------
float4x4	WorldViewProjection()
{
	return	mul(ViewProj, World);
}

float3	EyePos()
{
	return	float3(View[0].w, View[1].w, View[2].w);
}
