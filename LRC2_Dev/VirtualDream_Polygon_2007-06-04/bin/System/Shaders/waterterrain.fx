float4x4 mWVPTranspose;
float4 vLightDirAmbient0;


void vs_main(	in float4 inPos : POSITION0,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float4 inColor : COLOR,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float2 vUv1 : TEXCOORD1,
				out float2 vUv2 : TEXCOORD2,
				out float4 outColor : COLOR )
{
	vPos = mul(inPos, mWVPTranspose);	
	outColor = vLightDirAmbient0;
	outColor.w = inColor.w;
	//vUv = vPos.xy/vPos.w;
	vUv0 = inUv0;
	vUv1 = inUv1;
	vUv2.x = ((vPos.x/vPos.z) + 1)/2;
	vUv2.y = 1-(((vPos.y/vPos.z) + 1)/2);

	if(vUv2.x>1)vUv2.x = 1 - frac(vUv2.x);
	if(vUv2.y>1)vUv2.y = 1 - frac(vUv2.y);
	if(vUv2.x<0) vUv2.x = - vUv2.x;
	if(vUv2.y<0) vUv2.y = - vUv2.y;


}