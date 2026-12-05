float4x4 mWVPTranspose;
float4x4 mTemp;
float4 vHelper;


void vs_main(	in float4 inPos : POSITION0,
				in float4 inNormal : NORMAL,
				in float4 inColor : COLOR,
				in float4 inUv0 : TEXCOORD0,
				in float4 inUv1 : TEXCOORD1,
				in float4 inUv2 : TEXCOORD2,
				in float4 inUv3 : TEXCOORD3,
				out float4 vPos : POSITION0,
				out float4 vColor : COLOR,
				out float4 vUv0 : TEXCOORD0,
				out float4 vUv1 : TEXCOORD1,
				out float4 vUv2 : TEXCOORD2,
				out float4 vUv3 : TEXCOORD3 )
{
	vPos = mul(inPos, mWVPTranspose);
	float4 vNormal = mul(inNormal, mTemp);
	vColor = inColor;
	vColor.w = 1 - dot( vNormal, vHelper )*2;
	vUv0 = inUv0;
	vUv1 = inUv1;
	vUv2 = inUv2;
	vUv3 = inUv3;
}
