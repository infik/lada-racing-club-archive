float4x4 mWVPTranspose;
float4 vHelper;

void vs_main(	in float4 inPos : POSITION0,
				in float4 inColor : COLOR0,
				in float2 inUv0 : TEXCOORD0,
				in float2 inH	: TEXCOORD1,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float2 vScreenPos : TEXCOORD1,
				out float4 vColor : COLOR )
{
	vPos = mul(inPos, mWVPTranspose);
	//vUv0 = inUv0;
	vUv0.y = inUv0.y;
	vUv0.x = ((inH.x-vHelper.x)/(vHelper.y-vHelper.x))*vHelper.z;
	vColor = inColor;
	if(vHelper.x >= inH.x) vColor = 0;
	if(vHelper.y <= inH.x) vColor = 0;
	vScreenPos.x = ((vPos.x/vPos.w) + 1)/2;
	vScreenPos.y = 1-(((vPos.y/vPos.w) + 1)/2);
}