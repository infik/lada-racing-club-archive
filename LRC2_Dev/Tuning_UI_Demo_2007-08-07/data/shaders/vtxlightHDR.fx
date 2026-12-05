#include	"lib/common.fxh"
#include	"lib/common_HDR.fxh"
#include	"lib/lighting.fxh"

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float3	Normal 		: NORMAL;
	float2	TextureUV 	: TEXCOORD0;	
	float4	VertexLight	: COLOR;
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float2	TextureUV: TEXCOORD0;
	float3	Diffuse  : TEXCOORD1;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	output.Position = mul(WorldViewProjection(), input.Position);
	//output.Normal   = mul(WorldIT, input.Normal);
	output.TextureUV= input.TextureUV;
	output.Diffuse	= hdrDecodeRGBE8(input.VertexLight);
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	float4 baseColor = tex2D(sampDiffuse, input.TextureUV);

	pColor.rgb = baseColor.rgb * input.Diffuse;
	pColor.a = baseColor.a;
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

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha_test
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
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
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
		ZWriteEnable     = true;
		ZEnable		 = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = true;
		FillMode 	 = Solid;
		CullMode	 = NONE;
	}
}