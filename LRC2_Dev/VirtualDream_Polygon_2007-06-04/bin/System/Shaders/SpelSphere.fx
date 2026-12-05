float4x4 mWVPTranspose;
float4 vHelper;


void vs_main(	in float4 inPos : POSITION0,
				in float4 inColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float4 vColor : COLOR )
{
	vPos = mul(inPos, mWVPTranspose);
	//vColor = (inPos+1)/2;
	vColor = 1;
	vColor.w = 1 - max(0,dot( inPos, vHelper*0.3 ))*2;
	vUv0 = inUv0;
}
