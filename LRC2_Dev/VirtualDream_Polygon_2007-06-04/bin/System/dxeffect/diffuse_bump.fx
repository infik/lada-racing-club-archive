texture tex0 : TEX0;
texture tex1 : TEX1;
texture tex2 : TEX2;
texture tex3 : TEX3;
float4x4 WorldViewProjection : WORLDVIEWPROJECTION;

float4 vMainLightDir : DIRECTION;
float4 vMainLightDiffuse : DIFFUSE;
float4 vMainLightAmbient : AMBIENT;



sampler2D smpDiffuse : register(s0);
sampler2D smpLightmap : register(s1);
sampler2D smpBump : register(s2);


void vs_main(	in float4 inPos : POSITION0,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float2 vUv1 : TEXCOORD1,
				out float2 vUv2 : TEXCOORD2)
{
	vPos = mul( inPos, WorldViewProjection  );
	vUv0 = inUv0;
	vUv1 = inUv1;
	vUv2 = inUv2;
}

void ps_main(	in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				out float4 vColor : COLOR )
{
	float4 vDiffuse = tex2D(smpDiffuse,inUv0);
	//float4 vLightmap = tex2D(smpLightmap,inUv1);
	float4 vNormal = 2*tex2D(smpBump,inUv2)-1;
	vColor = max(dot(vMainLightDir,vNormal),0)*vMainLightDiffuse*vDiffuse + vMainLightAmbient;
}

technique test_technique
{
	pass p0
	{
		VertexShader = compile vs_2_0 vs_main();
		PixelShader = compile ps_2_0 ps_main();

		Texture[0] = <tex0>;
		Texture[1] = <tex1>;
		Texture[2] = <tex2>;
	}
}