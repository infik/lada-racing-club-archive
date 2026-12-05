#include	"lib/common.fxh"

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
	float4	Position : POSITION0;
	float2	TextureUV: TEXCOORD0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;

	float3 pos = mul (WorldView(), input.Position.xyz).xyz;
	output.Position = mul(Proj, float4(pos, 1));
//	output.Position = mul(WorldViewProjection(), input.Position);

	output.TextureUV= input.TextureUV;
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	pColor = tex2D(sampDiffuse, input.TextureUV);
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_1_0 vs_main();
		PixelShader      = compile ps_1_0 ps_main();
		ZWriteEnable     = false;
		ZEnable		     = false;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}
