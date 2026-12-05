	
sampler2D smpDiffuse : register( s0 );
sampler2D smpBump : register( s1 );
sampler2D smpReflection : register( s2 );
sampler2D smpLightMap : register ( s3 );

float4 vHelper;


sampler3D smpCubeMap : register( s3 );

void ps_main(	in float4 inColor : COLOR,
				in float2 inUvBump : TEXCOORD0,
				in float2 vUv2 : TEXCOORD1,
				in float2 inReflection : TEXCOORD2,
				in float2 inPlanarUV : TEXCOORD3,
				out float4 vColor : COLOR )
{
	float3 vNormal = (tex2D(smpBump,inUvBump))*vHelper.y + (tex2D(smpBump,vUv2))*vHelper.z;
	vNormal = (vNormal*2 - 1)/10;
	float2 vRefUv = inReflection + vNormal.xy;
	float4 vDiffuse = (tex2D(smpDiffuse,inUvBump)*vHelper.y + tex2D(smpDiffuse,vUv2)*vHelper.z);
	vColor = vDiffuse*tex2D(smpReflection,vRefUv)*1.5f*inColor;
	vColor *= (tex2D(smpLightMap,inPlanarUV)+0.3f)*2;
	vColor.w = 1;		
}