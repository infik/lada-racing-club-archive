// 
// .dat
sampler2D smpDiffuse : register( s0 );
//sampler2D smpShadowMap : register( s1 );

float4 ps_main(	in float4 vVertexColor : COLOR,	in float2 inUv0 : TEXCOORD0 , float2 intense : TEXCOORD2/*,
	float2 ShadowTexC : TEXCOORD3, float4 inShadow : TEXCOORD4*/ ) : COLOR
{	
	float4 vColor =  tex2D(smpDiffuse,inUv0);
	vColor *= intense.x;

//	float4 fMapDepth = tex2D( smpShadowMap, ShadowTexC );   
//    	float vShadow;
//    	vShadow = (fMapDepth.x > inShadow.z) ? 0.0f : fMapDepth.y;
//	vColor *= (1.0f-vShadow);
//	vColor = 1.0f;
	return vColor;
  
}

