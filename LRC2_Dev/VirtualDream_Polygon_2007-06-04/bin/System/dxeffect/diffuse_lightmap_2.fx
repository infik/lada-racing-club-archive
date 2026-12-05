texture tex0 : TEX0;
texture tex1 : TEX1;
float4x4 WorldViewProjection : WORLDVIEWPROJECTION;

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

// pixel shader
sampler2D samDiffuse : register(s0);
sampler2D samLightMap : register(s1);

float4 ps_main( in float2 inUvDiffuse : TEXCOORD0,
				in float2 inUvLightMap : TEXCOORD1 ) : COLOR
{
	return tex2D( samDiffuse, inUvDiffuse) * tex2D(samLightMap, inUvLightMap);
}


// base technique
technique test_technique
{
	pass p0
	{
		Texture[0] = <tex0>;	// diffuse
		Texture[1] = <tex1>;	// light map
	
// For FX
		VertexShader = compile vs_2_0 vs_main();
		PixelShader = compile ps_2_0 ps_main();
	
		/*
// for GF2Mx
		ColorOp[0] =  SelectArg1;
		ColorArg1[0] = Texture;
		ColorOp[1] = Modulate;
		ColorArg1[1] = Texture;
		ColorArg2[1] = Current;
		*/
		
	}
}