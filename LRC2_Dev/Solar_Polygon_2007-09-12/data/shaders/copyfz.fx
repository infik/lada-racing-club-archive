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
	output.Position = mul(WorldViewProjection(), input.Position);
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
		ZWriteEnable     = true;
		ZEnable		     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha_test
{
	pass p0
	{
		VertexShader     = compile vs_1_0 vs_main();
		PixelShader      = compile ps_1_0 ps_main();
		ZWriteEnable     = true;
		ZEnable		     = true;
		AlphaTestEnable  = true;
		AlphaFunc	 = Greater;
		AlphaRef	 = 0.98f;
		AlphaBlendEnable = false;
		FillMode 	 = Solid;
		CullMode	 = NONE;
	}
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha_blend
{
	pass p0
	{
		VertexShader     = compile vs_1_0 vs_main();
		PixelShader      = compile ps_1_0 ps_main();
		ZWriteEnable     = true;
		ZEnable		 = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = true;
		FillMode 	 = Solid;
		CullMode	 = NONE;
	}
}