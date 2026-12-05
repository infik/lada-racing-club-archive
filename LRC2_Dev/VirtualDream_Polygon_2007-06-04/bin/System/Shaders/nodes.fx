//
// .dat
float4x4 mWVPTranspose;
float4 vHelper;
float4 vgColor;

void vs_main(	in	float4 inPos : POSITION,
				in	float2 inUv : TEXCOORD0,
				out float4 outPos : POSITION,				
				out float4 outColor : COLOR,
				out float2 outUv : TEXCOORD0)
{
	outPos = mul(inPos, mWVPTranspose);
	outUv = inUv/vHelper.xy + vHelper.zw;
	outColor = vgColor;
}
