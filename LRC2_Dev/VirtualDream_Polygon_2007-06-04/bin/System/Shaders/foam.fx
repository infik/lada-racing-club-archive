//  
// .dat
float4x4 mWVPTranspose;
float4 vHelper;

void vs_main(	in float4 inPos : POSITION,
				in float4 vColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inR :  TEXCOORD2,
				out float4 outPos : POSITION,
				out float4 outColor : COLOR,
				out float2 outUv0 :  TEXCOORD0,
				out float2 outUv1 :  TEXCOORD1,
				out  float2 outUv2 :  TEXCOORD2)
{
	float k = sin(vHelper.x + inPos.x/2)*0.1f + sin(vHelper.x - inPos.z)*0.2f;
	inPos.y += k;
	
	outPos = mul(inPos, mWVPTranspose);
	
	outColor = vColor;
	outUv0 = inUv0;
	outUv0.y = outUv0.y/2;
	outUv1 = outUv0;
	outUv1.y += 0.5;
	outUv2 = inUv0;
	outUv0.x -= (1-abs(cos(vHelper.x*0.2f + inR.x)));
	outUv1.x -= (1-abs(cos(vHelper.x*0.4f + inR.x)));
}