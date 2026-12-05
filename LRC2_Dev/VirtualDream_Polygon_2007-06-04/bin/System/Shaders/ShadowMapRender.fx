//  diffuse + light map + shadow map 
// .dat

float4x4 mWVPTranspose;
float4x4 mShadowTranspose;
float4 vHelper;

void vs_main(	in float4 inPos : POSITION,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				out float4 outPos : POSITION,
				out float2 outUv0 : TEXCOORD0,
				out float2 outUv1 : TEXCOORD1,
				out float4 outShadow : TEXCOORD2)
{
	outPos = mul(inPos, mWVPTranspose);
	outShadow = mul(inPos, mShadowTranspose);
	//outShadow.z = (outShadow.z - vHelper.x)/vHelper.y;
	outUv0 = inUv0;
	outUv1 = inUv1;
}