//  diffuse + light map + shadow map 
// .dat

float4x4 mWVPTranspose;
float4x4 mShadowTranspose;
//float4 vHelper;
float4 vMainLightDir;
float4 vLightDirAmbient0;
float4 vLightDirColor0; 
float4x4 mWorldTranspose;
float4x4 mTemp;
float4 vCamDir;
float4 vBlockData;
float4 vTerrainData;

void vs_main(	in float4 inPos : POSITION,
				in float4 inNormal : NORMAL,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float4 inColor : COLOR,
				out float4 outPos : POSITION,
				out float2 outUv0 : TEXCOORD0,
				out float2 outUv1 : TEXCOORD1,
				out float4 outShadow : TEXCOORD2,
				out float2 uvBlock : TEXCOORD3,
				out float2 uvTerrain : TEXCOORD4,
				out float4 vShadowParam : TEXCOORD5,
				out float4 outColor : COLOR)
{
	outPos = mul(inPos, mWVPTranspose);
	//float4 wPos = mul(inPos,mWorldTranspose);
	outShadow = mul(inPos, mShadowTranspose);
	//outShadow.z = (outShadow.z - vHelper.x)/vHelper.y;
	outUv0 = inUv0;
	outUv1 = inUv1;
	//outColor = inColor;
	outColor = (vLightDirAmbient0 + vLightDirColor0*max(dot(inNormal,vMainLightDir),0))*inColor.x;
	//output.color2 = (vLightDirAmbient0 + vLightDirColor0*max(dot(input.normal,vMainLightDir),0))*input.diffuse.z;
	//outColor = inNormal;
	//outColor.w = abs(dot(inNormal,float3(0,1,0)));
	outColor.w = dot(mul(inNormal,mWorldTranspose),vCamDir);
	uvBlock.x = (inPos.x - vBlockData.x)/vBlockData.y;
	uvBlock.y = (inPos.z - vBlockData.z)/vBlockData.y;
	uvTerrain.x = (inPos.x - vTerrainData.x)/vTerrainData.z;
	uvTerrain.y = (inPos.z - vTerrainData.y)/vTerrainData.w;

	vShadowParam = 1-abs(dot(float4(0,1,0,0),inNormal));
}

