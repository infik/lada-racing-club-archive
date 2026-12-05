#define MAX_BONES 20

texture tex0 : TEX0;

float4x4 mViewProj : VIEWPROJ;
float4x4 mBonesMatix[MAX_BONES] : BONESMATRIX;


void vs_main(	in	float4 vInPos : POSITION,
				in	float4 vInNormal : NORMAL,
				in	float4 vInW : BLENDWEIGHT,
				in	int4 vInBone : BLENDINDICES,
				in	float2 vInUv0 : TEXCOORD0,
				out	float4 vPos : POSITION,
				out float2 vUv0 : TEXCOORD0,
				out	float4 vColor : COLOR )
{
	//vPos = vInPos;
	vPos = mul(vInPos, mBonesMatix[vInBone[0]])*vInW[0];
	vPos += mul(vInPos, mBonesMatix[vInBone[1]])*vInW[1];
	vPos += mul(vInPos, mBonesMatix[vInBone[2]])*vInW[2];
	vPos += mul(vInPos, mBonesMatix[vInBone[3]])*vInW[3];

	vPos = mul(vPos,mViewProj);
	vColor = vInNormal;
	
	vUv0 = vInUv0;
}

sampler2D smpDiffuse : register(s0);

void ps_main(	in	float4 vInColor : COLOR,
				in	float2 vUv0 : TEXCOORD0,
				out	float4 vColor : COLOR )
{
	//vColor = tex2D(smpDiffuse,vUv0);
	vColor = vInColor;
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