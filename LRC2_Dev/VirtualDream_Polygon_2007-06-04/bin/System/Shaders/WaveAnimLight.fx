//
// .dat
float4x4 mWVPTranspose;
float4 vHelper;
float4 vTerrainData;

float4 vMainLightDir;
float4 vLightDirAmbient0;
float4 vLightDirColor0; 

void vs_main(	in	float4 inPos : POSITION,
				in	float4 inNormal : NORMAL,
				in	float2 inUv0 : TEXCOORD0,
				in	float2 inUv1 : TEXCOORD1,
				in	float2 inUv2 : TEXCOORD2,
				in	float2 inRnd : TEXCOORD3,
				in	float4 inColor : COLOR,
				out float4 outPos : POSITION,
				out float2 outUv0 : TEXCOORD0,
				out float2 outUv1 : TEXCOORD1,
				out float4 outColor : COLOR)
{
	float fWaveOffset = sin(vHelper.x + inRnd.x + inPos.x/7)*inColor.w*0.1f;
	inPos.x += fWaveOffset;
	inPos.z += fWaveOffset;
	
	outPos = mul(inPos, mWVPTranspose);
	outUv0 = inUv0;
	outColor = (vLightDirAmbient0 + vLightDirColor0*max(dot(inNormal,vMainLightDir),0));
	outColor.w = abs(length(outPos.xy))/10;

	outUv1.x = (inPos.x - vTerrainData.x)/vTerrainData.z;
	outUv1.y = (inPos.z - vTerrainData.y)/vTerrainData.w;
	
}	
