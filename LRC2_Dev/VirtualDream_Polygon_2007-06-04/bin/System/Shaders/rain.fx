float4x4 mWVPTranspose;
float4 vHelper;
float4 vLineColor;

void vs_main(	in float4 inPos : POSITION0,
				in float4 inNormal : NORMAL,
				in float3 inUv : TEXCOORD0,
				in float3 inH : TEXCOORD1,
				in float4 inColor : COLOR,
				out float4 vPos : POSITION0,
				out float2 vUv : TEXCOORD0,
				out float4 vColor : COLOR )
{
	float fBlend = frac(vHelper.y*inH.y + inH.x);
	inPos.y -= vHelper.x*fBlend;
	//inPos.x += sin(vHelper.x + inPos.y+ inH.x)*0.05f + cos(vHelper.x + inPos.y+ inH.x*2)*0.03f;
	vPos = mul(inPos, mWVPTranspose);
	vColor = vLineColor;
	vColor.w = inColor.w;
	vUv = inUv;
}