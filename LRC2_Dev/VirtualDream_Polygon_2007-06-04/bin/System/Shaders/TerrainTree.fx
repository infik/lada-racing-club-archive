//
// .dat
float4x4 mWVPTranspose;

void vs_main(	in	float4 inPos : POSITION,
				in	float2 inUv0 : TEXCOORD0,
				in	float2 inUv0 : TEXCOORD1,
				out float4 outPos : POSITION,
				out float2 outUv0 : TEXCOORD0,
				out float2 outUv1 : TEXCOORD1,
				out float4 outColor : COLOR)
{
	outPos = mul(inPos, mWVPTranspose);
	outUv0 = inUv0;
	outUv1 = inUv1;
	outColor = 1;
}
