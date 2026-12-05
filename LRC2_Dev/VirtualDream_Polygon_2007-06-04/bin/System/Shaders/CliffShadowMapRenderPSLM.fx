// diffuse + shadow map
sampler2D smpDiffuse : register( s0 );
sampler2D smpLightmap : register( s1 );
sampler2D smpShadowMap : register( s2 );
sampler2D smpTerrain : register( s3 );
sampler2D smpTerrainLightmap : register( s4 );

//sampler2D smpShadowBorder : register( s3 );

float4 ps_main(	in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float4 inShadow : TEXCOORD2,
				in float2 uvBlock : TEXCOORD3,
				in float2 uvTerrain : TEXCOORD4,
				in float4 vShadowParam : TEXCOORD5,
				in float4 inColor : COLOR ) : COLOR
{
	float4 vColor;
	float4 fMapDepth;	
	//float fShadow;
	float fCliffTransparency;
	float4 vTerrainColor;
	float4 vTerrainLightMapColor;


	float2 ShadowTexC = 0.5 * inShadow.xy / inShadow.w + float2( 0.5, 0.5 );
    	ShadowTexC.y = 1.0f - ShadowTexC.y;
    	fMapDepth = tex2D( smpShadowMap, ShadowTexC );
 	//fShadow = (fMapDepth.x >= inShadow.z) ? 0.f : fMapDepth.y;
	
	//vColor = tex2D(smpDiffuse,inUv0) * tex2D(smpLightmap,inUv1) * inColor;

	vColor = tex2D(smpDiffuse,inUv0);
	fCliffTransparency = vColor.w;
	vTerrainColor = tex2D(smpTerrain,uvBlock);
	vColor = vColor*fCliffTransparency + vTerrainColor*(1.0f - fCliffTransparency);

	vColor *= tex2D(smpLightmap,inUv1) * inColor;
	
	vColor *= saturate( fMapDepth[1] + vShadowParam.x);
	
	vTerrainLightMapColor =  tex2D(smpTerrainLightmap,uvTerrain);
	vColor *= 2.0f*vTerrainLightMapColor;
	//vColor = vShadowParam;
	
    return vColor;
    
}

