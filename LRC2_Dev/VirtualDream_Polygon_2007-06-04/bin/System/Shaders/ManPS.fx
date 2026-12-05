sampler2D smpDiffuse : register( s0 );
sampler3D smpEnv : register( s1 );
sampler2D smpNormalMap : register( s2 );

float3 vLightDirDirection0;
float4 vLightDirAmbient0;
float4 vLightDirColor0;
float4 vLightDirSpecular0;

float4 ps_main( in float4 vInColor : COLOR,
				in float2 uv0 : TEXCOORD0,
				in float3 vEyeDir : TEXCOORD4,
				in float3 Tan_WTMX : TEXCOORD5,
				in float3 Tan_WTMY : TEXCOORD6,
				in float3 Tan_WTMZ : TEXCOORD7 ) : COLOR
{
	float4 vColor;
	float3 vNormal;
	float4 vNMap;
	vNMap = tex2D(smpNormalMap,uv0)*2-1;
	vNormal.x = dot(vNMap.xyz,Tan_WTMX);
	vNormal.y = dot(vNMap.xyz,Tan_WTMY);
	vNormal.z = dot(vNMap.xyz,Tan_WTMZ);
	
	//float fDotV = dot(vEyeDir,vNormal.xyz); 
	
	float fDiffuse = dot(vNormal,vLightDirDirection0);
	
	float4 vDiffuse = tex2D(smpDiffuse,uv0);
	float3 vReflect = reflect(-normalize(vEyeDir),vNormal);

	vColor = vDiffuse*tex3D(smpEnv,vNormal)*2;
	vColor += fDiffuse*saturate(pow(dot(vReflect,vLightDirDirection0),16 ))*vLightDirSpecular0*vDiffuse.w;
		
	return vColor;
}

