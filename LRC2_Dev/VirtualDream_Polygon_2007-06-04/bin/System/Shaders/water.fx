//  
// .dat
float4x4 mWVPTranspose;
float4 vHelper;
float4 vLightMapPlanar;

void vs_main(	in float4 inPos : POSITION,
				in float4 vColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				out float4 outPos : POSITION,
				out float4 outColor : COLOR,
				out float2 outUvBump :  TEXCOORD0,
				out float2 outUv1 :  TEXCOORD1,
				out float2 outWaterReflect : TEXCOORD2,
				out float2 outPlanarUv : TEXCOORD3 )
{
	float k = sin(vHelper.x + inPos.x/2)*0.1f + sin(vHelper.x - inPos.z)*0.2f;
	inPos.y += k;
	
	outPos = mul(inPos, mWVPTranspose);
	
	outColor = vColor;
	outUvBump = inUv0;
	//outUvBump.x -= vHelper.x*0.1;
	outUv1  = inUv1;
	
	outWaterReflect.x = ((outPos.x/outPos.z) + 1)/2;
	outWaterReflect.y = 1-(((outPos.y/outPos.z) + 1)/2);
	
	if(outWaterReflect.x>1)outWaterReflect.x = 1 - frac(outWaterReflect.x);
	if(outWaterReflect.y>1)outWaterReflect.y = 1 - frac(outWaterReflect.y);
	if(outWaterReflect.x<0) outWaterReflect.x = - outWaterReflect.x;
	if(outWaterReflect.y<0) outWaterReflect.y = - outWaterReflect.y;

	outPlanarUv	= inPos.xz + vLightMapPlanar.xy;
	outPlanarUv /= vLightMapPlanar.zw;
}