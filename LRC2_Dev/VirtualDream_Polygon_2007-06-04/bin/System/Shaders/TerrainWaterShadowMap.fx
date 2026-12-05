//  
// .dat

float4x4 mWVPTranspose;
float4x4 mShadowTranspose;
float4 vLightDirAmbient0;
float4 vCloudsScroll;


void vs_main(	in float4 inPos : POSITION,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				in float4 inColor : COLOR,
				out float4 outPos : POSITION,
				out float2 outUv0 : TEXCOORD0,
				out float2 outUv1 : TEXCOORD1,
				out float2 outUv2 : TEXCOORD2,
				out float2 ShadowTexC : TEXCOORD3,
				out float4 outShadow : TEXCOORD4,
				out float2 outWaterReflect : TEXCOORD5,
				out float2 outClouds : TEXCOORD6,
				out float4 outColor : COLOR)
{
	outPos = mul(inPos, mWVPTranspose);
	outShadow = mul(inPos, mShadowTranspose);
	outUv0 = inUv0;
	outUv1 = inUv1;
	outUv2 = inUv2;
	outClouds = inUv2 + vCloudsScroll.xy;
	outColor = vLightDirAmbient0;
	outColor.w = inColor.w;
	ShadowTexC = 0.5 * outShadow.xy / outShadow.w + float2( 0.5, 0.5 );
    ShadowTexC.y = 1.0f - ShadowTexC.y;

	outWaterReflect.x = ((outPos.x/outPos.z) + 1)/2;
	outWaterReflect.y = 1-(((outPos.y/outPos.z) + 1)/2);
	if(outWaterReflect.x>1)outWaterReflect.x = 1 - frac(outWaterReflect.x);
	if(outWaterReflect.y>1)outWaterReflect.y = 1 - frac(outWaterReflect.y);
	if(outWaterReflect.x<0) outWaterReflect.x = - outWaterReflect.x;
	if(outWaterReflect.y<0) outWaterReflect.y = - outWaterReflect.y;

}