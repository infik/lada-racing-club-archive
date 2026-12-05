//--------------------------------------------------------------------------------------
texture		tex0 : TEX0;
float4x4	WorldViewProjection : WORLDVIEWPROJECTION;
sampler2D	smpDiffuse : register(s0);
//--------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	vPos : POSITION;
	float2	vUV	 : TEXCOORD0;
	float4  vColor : COLOR0;
};

//--------------------------------------------------------------------------------------
struct	VS_OUTPUT
{
	float4	vPos : POSITION0;
	float2	vUV	 : TEXCOORD0;
	float4  vColor : COLOR0;
};

struct	PS_OUTPUT
{
	float4  vColor : COLOR0;
};


//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	output.vPos = mul(input.vPos, WorldViewProjection);
	output.vUV = input.vUV;
	output.vColor = input.vColor;
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in VS_OUTPUT input, out PS_OUTPUT output )
{
	output.vColor = float4(input.vColor.xyz, 0.5f);
}

technique alpha
{
	pass p0
	{
		VertexShader = compile vs_1_1 vs_main();
		PixelShader = compile ps_1_1 ps_main();
		ZWriteEnable    = true;
		AlphaBlendEnable= true;
		AlphaTestEnable = true;
		CullMode		= NONE;
		SrcBlend		= SRCALPHA;
		DestBlend		= INVSRCALPHA;
	}
}