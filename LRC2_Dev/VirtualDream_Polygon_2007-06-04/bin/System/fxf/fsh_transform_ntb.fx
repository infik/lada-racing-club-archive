// transform position by one matrix
// .dat

float4x4 mWorldTranspose;

void fTransform_ntb(	in float4 inPos : POSITION,
					in float3 vInNormal : NORMAL,
					in float3 vInTangent : TANGENT,
					in float3 vInBinormal : BINORMAL,
					out float3 vPos : r_Pos,
					out float3 vOutNormal : r_Normal,
					out float3 vOutTangent : r_Tangent,
					out float3 vOutBinormal : r_Binormal )
{
	vPos = mul(inPos, mWorldTranspose);
	vOutNormal = mul(vInNormal, (float3x3)mWorldTranspose);
	vOutTangent = mul(vInTangent, (float3x3)mWorldTranspose);
	vOutBinormal = mul(vInBinormal, (float3x3)mWorldTranspose);
};

vertexfragment fsh_transform_ntb = compile_fragment vs_2_0 fTransform_ntb();
