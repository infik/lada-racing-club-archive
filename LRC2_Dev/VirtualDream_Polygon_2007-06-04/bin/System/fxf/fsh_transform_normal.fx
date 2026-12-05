// transform position by one matrix
// .dat

float4x4 mWorldTranspose;

void fTransform_normal(	in float4 inPos : POSITION,
					in float3 vInNormal : NORMAL,
					out float3 vPos : r_Pos,
					out float3 vOutNormal : r_Normal)
{
	vPos = mul(inPos, mWorldTranspose);
	vOutNormal = mul(vInNormal, (float3x3)mWorldTranspose);
};

vertexfragment fsh_transform_normal = compile_fragment vs_2_0 fTransform_normal();
