// animation line2 transform ( for wing )
// .dat

float4x4 mWVPTranspose;
float4x4 mViewProjTranspose;
float4x4 mWorldArrayTranspose [20];
float4 vHelper;
float4 vWing;

void f_fsh_line2_transform_wing(	in float4 inPos		: POSITION0,
								in float  inWeights	: BLENDWEIGHT,
								in int2	  inInd		: BLENDINDICES,
								in float4 inUv0		: TEXCOORD0,// x,y = uv, z = age, w - num line
								in float3 inMoveDir : TEXCOORD1,
								out float4 vPos : r_Pos )
{
	inPos.x -= vWing.x * inInd[0]*(1-inWeights);
	inPos.x -= vWing.x * inInd[1]*(inWeights);
	
	inPos.y += sin(-vHelper.w*15 + inUv0.z*3- inUv0.w*2)*0.1f * inUv0.z;
	inPos.y -= cos(-vHelper.w*5 + inUv0.z*2- inUv0.w)*0.2f * inUv0.z;
	inPos.z += cos(-vHelper.w*6 + inUv0.z +inUv0.w)*0.3f * inUv0.z;
	
	vPos = mul(inPos, mWorldArrayTranspose[inInd[0]])*(1-inWeights);
	vPos += mul(inPos, mWorldArrayTranspose[inInd[1]])*inWeights;
	vPos = mul(vPos, mViewProjTranspose);
}

vertexfragment fsh_line2_transform_wing = compile_fragment vs_2_0 f_fsh_line2_transform_wing();