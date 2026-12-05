float fSpecularPower = 32;						// specular power
float4 vSpecularColor = { 1,1,0,1 };			// specular liting color
float4 vBackColor = { 0.3f, 0.3f, 1.0f, 1 };	// ambient color [ 0...1,0...1,0...1,1]


texture tex0 : TEX0;
texture tex1 : TEX1;
texture tex2 : TEX2;
texture tex3 : TEX3;
float4x4 WorldViewProjection : WORLDVIEWPROJECTION;
float4x4 World : WORLD;

float4 vMainLightDir : DIRECTION; 
float4 vMainLightDiffuse : DIFFUSE;
float4 vMainLightAmbient : AMBIENT;

sampler2D smpDiffuse : register(s0);
sampler2D smpBump : register(s1);
sampler2D smpSpec : register(s2);


void vs_main(	in float4 inPos : POSITION0,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float2 vUv1 : TEXCOORD1,
				out float2 vUv2 : TEXCOORD2,
				out float4 vVPos : TEXCOORD3)
{
	vPos = mul( inPos, WorldViewProjection  );
	vUv0 = inUv0;
	vUv1 = inUv1;
	vUv2 = inUv2;
	
	vVPos = mul( inPos, World );
	
}

void ps_main(	in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				in float4 vPos : TEXCOORD3,
				out float4 vColor : COLOR )
{
	float4 vDiffuse = tex2D(smpDiffuse,inUv0);
	float4 vNormal = tex2D(smpBump,inUv1);
	vNormal = 2*vNormal-1;
	vNormal.x =-vNormal.x;
	
	float fSpecular=0;
	float fBackFace=0;
	float fSpecularInt = tex2D(smpSpec, inUv0);
	float fDiffuse = dot(vMainLightDir,vNormal);

	if(fDiffuse>0)
	{
		fSpecular = min(pow(fDiffuse,fSpecularPower),1)* fSpecularInt;
	}
	else
	{
		fBackFace = -fDiffuse;
		fDiffuse = 0;
	}
	
	vColor = vMainLightAmbient;
	vColor += fDiffuse*vMainLightDiffuse*vDiffuse;
	vColor += fBackFace*vBackColor*vDiffuse;
	vColor += fSpecular * vSpecularColor;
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