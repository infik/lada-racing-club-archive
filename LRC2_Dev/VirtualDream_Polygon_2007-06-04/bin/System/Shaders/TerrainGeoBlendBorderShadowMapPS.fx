// 
// .dat

sampler2D smpCanves			: register( s0 );
sampler2D smpBrush			: register( s1 );
sampler2D smpLightMap		: register( s2 );
sampler2D smpShadowBorder	: register( s4 );
sampler2D smpShadowMap		: register( s5 );
sampler2D smpClouds			: register( s6 );

float4 ps_main(	in float4 vVertexColor : COLOR,
				in float2 inUv0 : TEXCOORD0,
				in float2 inUv1 : TEXCOORD1,
				in float2 inUv2 : TEXCOORD2,
				in float2 ShadowTexC : TEXCOORD3,
				in float4 inShadow : TEXCOORD4,
				in float2 inClouds : TEXCOORD5
				) : COLOR
{	
    float4 fMapDepth = tex2D( smpShadowMap, ShadowTexC );   
    float vShadow;
    vShadow = (fMapDepth.x > inShadow.z) ? 0.0f : fMapDepth.y;
    vShadow = vShadow*tex2D(smpShadowBorder, saturate(ShadowTexC));
    float4 vDiffuse = tex2D(smpCanves,inUv0)*(1-vVertexColor.w);
    vDiffuse += tex2D(smpBrush,inUv1)*(vVertexColor.w);
	float4 vColor = vDiffuse*(1-vShadow)*tex2D(smpLightMap,inUv2)*vVertexColor* tex2D(smpClouds, inClouds)*2;
	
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

