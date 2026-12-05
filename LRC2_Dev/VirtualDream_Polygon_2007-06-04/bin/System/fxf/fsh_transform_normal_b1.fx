// transform position by 3 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_normal_b1(	in float4 vInPos : POSITION,
					in float3 vInNormal : NORMAL,
					in int vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos,
					out float3 vOutNormal : r_Normal )
{
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone]);
	vOutNormal = mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone]);
};

vertexfragment fsh_transform_normal_b1 = compile_fragment vs_2_0 fTransform_normal_b1();
