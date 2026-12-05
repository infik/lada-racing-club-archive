float4x4 mWVPTranspose;

void vs_main(	in float4 inPos : POSITION0,
				in float2 inUv : TEXCOORD0,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD1,
				out float2 vUv1 : TEXCOORD0,
				out float4 vColor : COLOR )
{
	vPos = mul(inPos, mWVPTranspose);	
	//vColor = float4(0.6f,0.6f,1,1);
	vColor = float4(0,0,0,1);
	//vUv = vPos.xy/vPos.w;
	vUv0 = inUv;
	vUv1.x = ((vPos.x/vPos.z) + 1)/2;
	vUv1.y = 1-(((vPos.y/vPos.z) + 1)/2);

}