#include	"lib/common.fxh"
#include	"lib/common_HDR.fxh"
#include	"lib/velocity.fxh"

texture	EnvMapRGB
<
>;

texture	EnvMapL16
<
>;

samplerCUBE	sampEnvMapRGB = sampler_state
{
	Texture = <EnvMapRGB>;
	MaxAnisotropy = 16;
	MagFilter = ANISOTROPIC;
	MinFilter = ANISOTROPIC;
	MipFilter = LINEAR;
};

samplerCUBE	sampEnvMapL16 = sampler_state
{
	Texture = <EnvMapL16>;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};



//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float2	TextureUV 	: TEXCOORD0;	
};

struct	VS_OUTPUT
{
	float4	Position	: POSITION0;
	float3	EnvMapDir	: TEXCOORD0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;

	float3 pos = mul(World, input.Position).xyz;
	output.EnvMapDir = pos;
	pos *= 10.0f;	
	output.Position = mul(Proj, float4(mul(View, pos).xyz, 1));
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	float3	envMapColor = texCUBE(sampEnvMapRGB, input.EnvMapDir).rgb;
	envMapColor *= hdrGetLum(texCUBE(sampEnvMapL16, input.EnvMapDir).r);

	pColor.rgb = envMapColor;
	pColor.a = 1.0f;
}

technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
		ZWriteEnable     = false;
		ZEnable		     = false;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = None;
	}
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT_VELOCITY vs_velocity(VS_INPUT input)
{
	VS_OUTPUT_VELOCITY output;

    float4 vPosProjSpaceCurrent = mul(Proj, float4(mul(View, mul(World, input.Position).xyz).xyz, 1));
	float4 vPosProjSpaceLast = mul(Proj, float4(mul(LastView, mul(LastWorld, input.Position).xyz).xyz, 1));

	output.Position = vPosProjSpaceCurrent;
	output.PosProjSpaceCurrent = vPosProjSpaceCurrent;
	output.PosProjSpaceLast = vPosProjSpaceLast;
	output.Depth = float4(60000.0f, 0.0f, 1.0, 1.0);
	
	return	output;
}

technique rtsVelocity
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_velocity();
		PixelShader      = compile ps_2_0 ps_velocity();
		ZWriteEnable     = false;
		ZEnable		     = false;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = None;
	}
}
