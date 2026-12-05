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
};

//--------------------------------------------------------------------------------------
struct	VS_OUTPUT
{
	float4	vPos : POSITION0;
	float2	vUV	 : TEXCOORD0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	output.vPos = mul(input.vPos, WorldViewProjection);
	output.vUV = input.vUV;
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in VS_OUTPUT input, out float4 vColor : COLOR )
{
 	vColor = tex2D(smpDiffuse , input.vUV);
//	vColor = float4(tex2D(smpDiffuse , input.vUV).xyz, 0.5f);	
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader = compile vs_1_1 vs_main();
		PixelShader = compile ps_1_1 ps_main();
		Texture[0] = <tex0>;
		ZWriteEnable = true;
	    CullMode	= NONE;
	}
}

/*
technique alpha
{
	pass p0
	{
		VertexShader = compile vs_1_1 vs_main();
		PixelShader = compile ps_1_1 ps_main();
		Texture[0] = <tex0>;
		ZWriteEnable    = true;
		AlphaBlendEnable= true;
		AlphaTestEnable = true;
		CullMode		= NONE;
		SrcBlend		= SRCALPHA;
		DestBlend		= INVSRCALPHA;
	}
}
*/
//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
/*technique alpha_test
{
	pass p0
	{
		VertexShader	= compile vs_1_1 vs_main();
		PixelShader		= compile ps_1_1 ps_main();
		Texture[0]		= <tex0>;
		ZWriteEnable    = true;
		AlphaTestEnable = true;
		AlphaRef	    = 0.8f;
		AlphaFunc		= GREATER;
	}
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha
{
	pass p0
	{
		VertexShader	= compile vs_1_1 vs_main();
		PixelShader		= compile ps_1_1 ps_main();
		Texture[0]		= <tex0>;
		ZWriteEnable    = true;
		AlphaBlendEnable= false;
		AlphaTestEnable = false;
		CullMode		= NONE;
		SrcBlend		= SRCALPHA;
		DstBlend		= INVSRCALPHA;
	}
}*/