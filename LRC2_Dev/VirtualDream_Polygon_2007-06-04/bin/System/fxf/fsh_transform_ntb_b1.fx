// transform position by 3 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_ntb_b1(	in float4 vInPos : POSITION,
					in float3 vInNormal : NORMAL,
					in float3 vInTangent : TANGENT,
					in float3 vInBinormal : BINORMAL,
					in int vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos,
					out float3 vOutNormal : r_Normal,
					out float3 vOutTangent : r_Tangent,
					out float3 vOutBinormal : r_Binormal )
{
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone]);
	vOutNormal = mul(vInNormal, (float3x3)mWorldArrayTranspose[vInBone]);
	vOutTangent = mul(vInTangent, (float3x3)mWorldArrayTranspose[vInBone]);
	vOutBinormal = mul(vInBinormal, (float3x3)mWorldArrayTranspose[vInBone]);
};

vertexfragment fsh_transform_ntb_b1 = compile_fragment vs_2_0 fTransform_ntb_b1();
