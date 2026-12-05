float4x4 mWVPTranspose;
float4 vHelper;

void vs_main(	in float4 inPos : POSITION0,
				in float2 inUv0 : TEXCOORD0,
				in float2 inH	: TEXCOORD1,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float4 vColor : COLOR )
{
	vPos = mul(inPos, mWVPTranspose);
	vUv0.y = inUv0.y;
	vUv0.x = (inH.x-vHelper.x)/(vHelper.y-vHelper.x);
	vColor = 1;
	if(vHelper.x >= inH.x) vColor = 0;
	if(vHelper.y <= inH.x) vColor = 0;
	
}