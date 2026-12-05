//
shared texture tex0 : TEX0;
shared texture tex1 : TEX1;
shared texture tex2 : TEX2;
shared texture tex3 : TEX3;
shared float4x4 WorldViewProjection : WORLDVIEWPROJECTION;

// vertex shader
void vs_main(	in float4 inPos : POSITION0,
			in float2 inUv0 : TEXCOORD0,
			in float2 inUvLightMap : TEXCOORD1,
			out float4 vPos : POSITION0,
			out float2 vUv0 : TEXCOORD0,
			out float2 vUvLightMap : TEXCOORD1 )
{
	vPos = mul( inPos, WorldViewProjection);
	vUv0 = inUv0;
	vUvLightMap = inUvLightMap;
}


// base technique
technique test_technique
{
	pass p0
	{
		VertexShader = compile vs_2_0 vs_main();
		PixelShader = 0;
	
		ColorOp[0] =  SelectArg1;
		ColorArg1[0] = Texture;
		ColorOp[1] = Modulate;
		ColorArg1[1] = Texture;
		ColorArg2[1] = Current;
		
		//AlphaBlendEnable = true;
		//SrcBlend = one;
		//DestBlend = one;
		
		
		Texture[0] = <tex0>;	// diffuse
		Texture[1] = <tex1>;	// light map
	}
}