// transform position by 1 bones
// .dat

#define MAX_BONES 20
float4x3 mWorldArrayTranspose [MAX_BONES];

void fTransform_b1(	in float4 vInPos : POSITION,
					in int vInBone : BLENDINDICES,
					out float3 vOutPos : r_Pos )
{
	vOutPos = mul(vInPos, mWorldArrayTranspose[vInBone]);
};

vertexfragment fsh_transform_b1 = compile_fragment vs_2_0 fTransform_b1();
