// diffuse + shadow map
sampler2D smpDiffuse : register( s0 );
sampler2D smpShadowMap : register( s2 );
sampler2D smpShadowBorder : register( s3 );

float4 ps_main(	in float2 inUv0 : TEXCOORD0,
				in float4 inShadow : TEXCOORD2) : COLOR
{	
	float2 ShadowTexC = 0.5 * inShadow.xy / inShadow.w + float2( 0.5, 0.5 );
    ShadowTexC.y = 1.0f - ShadowTexC.y;
    float fMapDepth = tex2D( smpShadowMap, ShadowTexC );
    float fShadow = (fMapDepth > inShadow.z) ? 0.0f : 1;
    fShadow = fShadow * tex2D(smpShadowBorder, saturate(ShadowTexC));
    float4 vColor = (1-fShadow) * tex2D(smpDiffuse,inUv0);
    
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

