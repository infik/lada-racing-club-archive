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
float4x4	Proj 	: PROJECTION;

//--------------------------------------------------------------------------------------
// Global lighting info
//--------------------------------------------------------------------------------------
float3		vSunDirection = {0, -0.7071, -0.7071};
float3		vSunColor = {1, 1, 1};

//--------------------------------------------------------------------------------------
// Common objects parameters
//--------------------------------------------------------------------------------------
float4	ObjectColor
<
    string UIName = "ObjectColor";
> = {1.0f, 1.0f, 1.0f, 1.0f};

struct vertexInputTangent {
    float4 Position	: POSITION;
    float3 Normal	: NORMAL;
    float2 UV0		: TEXCOORD0;
    float3 Tangent  : TANGENT;
    float3 Binormal : BINORMAL;
    float4 Color	: COLOR;
};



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

float4x4	WorldView()
{
	return	mul(View, World);
}

float4x4	WorldViewIT()
{
	return	mul(ViewIT, WorldIT);
}

float3	EyePos()
{
	return	float3(View[0].w, View[1].w, View[2].w);
}

float GetFresnel(float ref, float v_dot_n)
{
	float fresnel = ref + (1.0 - ref) * pow(1.0 - v_dot_n, 5.0);
	return fresnel;
}
