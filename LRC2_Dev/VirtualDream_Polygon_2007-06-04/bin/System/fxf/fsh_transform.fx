// transform position by one matrix
// .dat

float4x4 mWorldTranspose;

void fTransform(	in float4 inPos : POSITION,
					out float3 vOutPos : r_Pos )
{
	vOutPos = mul(inPos, (float4x3)mWorldTranspose);
};

vertexfragment fsh_transform = compile_fragment vs_2_0 fTransform();
