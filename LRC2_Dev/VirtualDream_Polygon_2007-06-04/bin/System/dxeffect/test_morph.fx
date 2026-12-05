float4x4 mWVP : WORLDVIEWPROJECTION;
float4 vAnimParam : ANIMPARAM;

texture tex0 : TEX0;


void vs_main(	in	float4 vInPos : POSITION,
				in	float4 vInNormal : NORMAL,
				in	float2 vInUv0 : TEXCOORD0,
				in	float4 vInPos1 : POSITION1,
				in	float4 vInNormal1 : NORMAL1,
				out	float4 vPos : POSITION,
				out float2 vUv0 : TEXCOORD0,
				out	float4 vColor : COLOR )
{
	//vInPos = vInPos*(1-vAnimParam.x) + vInPos1*vAnimParam.x;
	vInPos = vInPos;
	vPos = mul(vInPos, mWVP);
	vColor = vInNormal;	
	vUv0 = vInUv0;
}

sampler2D smpDiffuse : register(s0);

void ps_main(	in	float4 vInColor : COLOR,
				in	float2 vUv0 : TEXCOORD0,
				out	float4 vColor : COLOR )
{
	vColor = vInColor;
	//vColor = tex2D(smpDiffuse,vUv0);
}

technique test_technique
{
	pass p0
	{
		VertexShader = compile vs_2_0 vs_main();
		PixelShader = compile ps_2_0 ps_main();
		//CullMode = none;
		Texture[0] = <tex0>;
	}
}