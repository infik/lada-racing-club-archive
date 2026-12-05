// transform position by 2 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_b2(	in float4 vInPos : POSITION,
					in float1 vInW : BLENDWEIGHT,
					in int2 vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos )
{
	float fLastW = 1 - vInW[0];
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone[0] ]) * vInW[0];
	vOutPos += mul(vInPos, mWorldArrayTranspose[vInBone[1] ]) * fLastW;
};

vertexfragment fsh_transform_b2 = compile_fragment vs_2_0 fTransform_b2();
