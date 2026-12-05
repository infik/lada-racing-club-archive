// diffuse * min(shadow map,lightmap) * vertex light
// .dat

sampler2D smpDiffuse : register( s0 );
sampler2D smpLightMap : register( s1 );
sampler2D smpShadowMap : register( s2 );
sampler2D smpShadowBorder : register( s3 );

float4 ps_main(	in float4 vVertexColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float4 inShadow : TEXCOORD2,
				in float2 ShadowTexC : TEXCOORD3
				) : COLOR
{	
	
	//float2 ShadowTexC = 0.5 * inShadow.xy / inShadow.w + float2( 0.5, 0.5 );
    //ShadowTexC.y = 1.0f - ShadowTexC.y;
    float fMapDepth = tex2D( smpShadowMap, ShadowTexC );
    float vShadow;
    vShadow = (fMapDepth > inShadow.z) ? 0.0f : 0.8f;
    vShadow = vShadow*tex2D(smpShadowBorder, saturate(ShadowTexC));
	float4 vColor = vVertexColor *tex2D(smpDiffuse,inUv0)*(1-vShadow)*tex2D(smpLightMap,inUv1);
    
    /*
    if(ShadowTexC.y > 1.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.y < 0.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.x > 1.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.x < 0.0f) vColor = float4(1,0,0,1);
    if(inShadow.z < 0) vColor = float4(0,0,1,1);
    if(inShadow.z > 1) vColor = float4(0,0,1,1);
    */
    
    return vColor;
    
}

