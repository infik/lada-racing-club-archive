// standart line2 transform
// .dat

float4x4 mWVPTranspose;

void f_fsh_line2_transform_standart(	in float4 inPos : POSITION0,
										//in float3 inMoveDir : TEXCOORD1,
										out float4 vPos : r_Pos )
{
	vPos = mul(inPos, mWVPTranspose);
}

vertexfragment fsh_line2_transform_standart = compile_fragment vs_2_0 f_fsh_line2_transform_standart();