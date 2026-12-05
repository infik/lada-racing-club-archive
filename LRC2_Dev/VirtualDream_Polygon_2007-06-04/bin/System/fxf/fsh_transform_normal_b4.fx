// transform position by 4 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_normal_b4(	in float4 vInPos : POSITION,
					in float3 vInNormal : NORMAL,
					in float3 vInW : BLENDWEIGHT,
					in int4 vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos,
					out float3 vOutNormal : r_Normal )
{
	float fLastW = 1 - vInW[0] - vInW[1] - vInW[2];
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[1] ]) * vInW[1];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[2] ]) * vInW[2];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[3] ]) * fLastW;
	
	vOutNormal = mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutNormal += mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone[1] ]) * vInW[1];
	vOutNormal += mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone[2] ]) * vInW[2];
	vOutNormal += mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone[3] ]) * fLastW;
};

vertexfragment fsh_transform_normal_b4 = compile_fragment vs_2_0 fTransform_normal_b4();
