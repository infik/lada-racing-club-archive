//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float4	VertexColor : COLOR;
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float4	Color	 : COLOR0;
};

#include	"lib/common.fxh"

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	output.Position = mul(WorldViewProjection(), input.Position);
	output.Color = input.VertexColor;
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	pColor = input.Color;
}

technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();

		ZWriteEnable     = true;
		ZEnable		 	 = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		CULLMODE		 =	NONE;
//		LIGHTING		 =	FALSE;
	}
}

