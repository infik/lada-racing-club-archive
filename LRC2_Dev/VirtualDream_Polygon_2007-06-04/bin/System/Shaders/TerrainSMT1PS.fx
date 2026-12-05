// 
// .dat
sampler2D smpDiffuse : register( s0 );
sampler2D smpShadowMap : register( s1 );
sampler2D smpTerrainLightMap : register( s2 );

float4 ps_main(	in float4 vVertexColor : COLOR,	in float4 vDifColor : COLOR1, in float2 inUv0 : TEXCOORD0 ,
	float2 ShadowTexC : TEXCOORD3, float2 inUVTerrain : TEXCOORD2, float4 inShadow : TEXCOORD4 ) : COLOR
{	
	float4 vColor =  tex2D(smpDiffuse,inUv0);
	
	vColor *= vDifColor;
	
	
	float4 fMapDepth = tex2D(smpShadowMap,ShadowTexC);   
	vColor *= fMapDepth[1];
	vColor *= 2.0f*tex2D(smpTerrainLightMap,inUVTerrain);

	return vColor;
  
}

