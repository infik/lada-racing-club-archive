float4x4 mWVPTranspose;
float4x4 mTemp;
float4x4 mWorldTranspose;
float4 vHelper;
float4 vCamDir;
float4 vgColor;

void vs_main(	in float4 inPos : POSITION0,
				in float4 inNormal : NORMAL,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				out float4 vPos : POSITION0,
				out float4 vColor : COLOR,
				out float2 vUv0 : TEXCOORD0,
				out float2 vScreenPos : TEXCOORD1,
				out float4 vNormal : TEXCOORD2 )
{
	vPos = mul(inPos, mWVPTranspose);
	vNormal = mul(inNormal,mTemp)*vHelper.z;
	vColor = vgColor;
	vColor.w = dot(mul(inNormal,mWorldTranspose), vCamDir);
	
	vScreenPos.x = ((vPos.x/vPos.w) + 1)/2;
	vScreenPos.y = 1-(((vPos.y/vPos.w) + 1)/2);
	
	vUv0 = inUv0;
}
