//
shared texture tex0 : TEX0;
shared texture tex1 : TEX1;
shared float4x4 WorldViewProjection : WORLDVIEWPROJECTION;
//shared float4x4 World;
shared float4x4 WorldView : WORLDVIEW;
shared float4x4 View : VIEW;

float3 lightpos : POSITION
<
	string UIName="Light Position";
> = { 50.0, 200.0, -25.0 };

// vertex shader
void vs_main(	in float4 inPos : POSITION0,
			in float2 inUv0 : TEXCOORD0,
			in float3 inNormal : NORMAL,
			out float4 vPos : POSITION0,
			out float2 vUv0 : TEXCOORD0
//			,out float3 vColor : COLOR0
			,out float2 vUv1 : TEXCOORD1
)
{
	vPos = mul( inPos, WorldViewProjection);
	vUv0 = inUv0;

	float3 vp = mul (inPos, WorldView);
	float4 lp = float4 (lightpos.x, lightpos.y, lightpos.z, 1);
	lp = mul (lp, View);
//	float3 lp = float3 (0,0,0);
	vUv1.x = dot (mul (inNormal, WorldView), normalize (lp - vp))*0.5 + 0.5;
	vUv1.y = 0;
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
		TexCoordIndex[1] = 1;

		
		//AlphaBlendEnable = true;
		//SrcBlend = one;
		//DestBlend = one;
		
		
		Texture[0] = <tex0>;	// diffuse
		Texture[1] = <tex1>;	// toon map

	}
}
