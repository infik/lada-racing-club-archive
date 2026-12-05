// transform position by 4 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_ntb_b4(	in float4 vInPos : POSITION,
					in float3 vInNormal : NORMAL,
					in float3 vInTangent : TANGENT,
					in float3 vInBinormal : BINORMAL,
					in float3 vInW : BLENDWEIGHT,
					in int4 vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos,
					out float3 vOutNormal : r_Normal,
					out float3 vOutTangent : r_Tangent,
					out float3 vOutBinormal : r_Binormal )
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
	
	vOutTangent = mul(vInTangent, (float3x3)mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutTangent += mul(vInTangent, (float3x3)mWorldArrayTranspose[vInBone[1] ]) * vInW[1];
	vOutTangent += mul(vInTangent, (float3x3)mWorldArrayTranspose[vInBone[2] ]) * vInW[2];
	vOutTangent += mul(vInTangent, (float3x3)mWorldArrayTranspose[vInBone[3] ]) * fLastW;
	
	vOutBinormal = mul(vInBinormal, (float3x3)mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutBinormal += mul(vInBinormal, (float3x3)mWorldArrayTranspose[vInBone[1] ]) * vInW[1];
	vOutBinormal += mul(vInBinormal, (float3x3)mWorldArrayTranspose[vInBone[2] ]) * vInW[2];
	vOutBinormal += mul(vInBinormal, (float3x3)mWorldArrayTranspose[vInBone[3] ]) * fLastW;
};

vertexfragment fsh_transform_ntb_b4 = compile_fragment vs_2_0 fTransform_ntb_b4();
