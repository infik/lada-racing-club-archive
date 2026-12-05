// transform position by 3 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_b3(	in float4 vInPos : POSITION,
					in float2 vInW : BLENDWEIGHT,
					in int3 vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos )
{
	float fLastW = 1 - vInW[0] - vInW[1];
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[1] ]) * vInW[1];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[2] ]) * fLastW;
};

vertexfragment fsh_transform_b3 = compile_fragment vs_2_0 fTransform_b3();
