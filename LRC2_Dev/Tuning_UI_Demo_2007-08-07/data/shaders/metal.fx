#include	"lib/common.fxh"
#include	"lib/lighting.fxh"

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float3	Normal 		: NORMAL;
	float2	TextureUV 	: TEXCOORD0;	
	float4	VertexColor : COLOR;
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float3	Normal	 : TEXCOORD2;
	float2	TextureUV: TEXCOORD0;
	float4	Color	 : COLOR0;
	float3	Reflect	 : TEXCOORD3;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	float3 wPos = mul(World, input.Position).xyz;
	
	output.Position = mul(WorldViewProjection(), input.Position);
	output.Normal   = mul(WorldIT, input.Normal);
	output.TextureUV= input.TextureUV;
	output.Color 	= input.VertexColor * ObjectColor;
	output.Reflect = reflect(EyePos() - wPos, output.Normal);
		
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{	
	float3  lightOut = input.Reflect;
	float3	envColor = texCUBE(sampEnvmap, lightOut);
		
	pColor = float4(envColor, 1.0f);
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
		ZWriteEnable     = true;
		ZEnable		     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}
