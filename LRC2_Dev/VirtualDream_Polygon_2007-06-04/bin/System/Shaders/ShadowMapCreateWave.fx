//
// .dat
float4x4 mWVPTranspose;
float4 vHelper;

void vs_main(	in	float4 inPos : POSITION,
				in	float2 inUv0 : TEXCOORD0,
				in	float2 inRnd : TEXCOORD3,
				in	float4 inColor : COLOR,
				out float4 outPos : POSITION,
				out float2 outDepth : TEXCOORD0,
				out float2 outUv0 : TEXCOORD1)
{
	float fWaveOffset = sin(vHelper.x +inRnd.x+ inPos.x/7)*inColor.w*0.1f;
	inPos.x += fWaveOffset;
	inPos.z += fWaveOffset;

	outPos = mul(inPos, mWVPTranspose);
	outDepth.xy = outPos.zw;
	outUv0 = inUv0;
}
