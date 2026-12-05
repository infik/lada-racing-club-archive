//
// .dat
float4x4 mWVPTranspose;

void vs_main(	in	float4 inPos : POSITION,
				in	float2 inUv0 : TEXCOORD0,
				out float4 outPos : POSITION,
				out float2 outDepth : TEXCOORD0,
				out float2 outUv0 : TEXCOORD1)
{
	outPos = mul(inPos, mWVPTranspose);
	outDepth.xy = outPos.zw;
	outUv0 = inUv0;
}
