float4x4 mWVPTranspose;
float4 vDir;
float4 vHelper;


void vs_main(	in float4 inPos : POSITION0,
				in float4 inColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float2 vScreenPos : TEXCOORD1,
				out float4 vNormal : TEXCOORD2,
				out float4 vColor : COLOR )
{
	vPos = inPos;
	vPos.xyz *= vHelper.x;
	vPos = mul(vPos , mWVPTranspose);
	//vColor = (inPos+1)/2;
	vColor = 1;
	vColor.w = 1 - max(0,dot( inPos*vHelper.y, vDir ))*2;
	vColor.w *= vHelper.z;
	vUv0 = inUv0;
	
	vNormal = -inPos;
	vScreenPos.x = ((vPos.x/vPos.w) + 1)/2;
	vScreenPos.y = 1-(((vPos.y/vPos.w) + 1)/2);

}
