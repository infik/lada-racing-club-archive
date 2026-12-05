// .dat
sampler2D smpBrush0 : register( s0 );
sampler2D smpBrush1 : register( s1 );
sampler2D smpShadowMap : register( s2 );

float4 ps_main(	in float4 vVertexColor : COLOR,	in float4 vDifColor : COLOR1,	in float2 inUv0 : TEXCOORD0 , in float2 inUv1 : TEXCOORD1,
	float2 ShadowTexC : TEXCOORD3, float4 inShadow : TEXCOORD4) : COLOR
{	
	float4 vColor0 =  tex2D(smpBrush0,inUv0);
	float4 vColor1 =  tex2D(smpBrush1,inUv1);
	float fAlpha = vColor1.w;
	float4 vColor = vColor0*(1.0f-fAlpha) + vColor1*fAlpha;
	//return vColor;

	//vColor *= intense.x;
	vColor *= vDifColor;

	float4 fMapDepth = tex2D( smpShadowMap, ShadowTexC );   
    	float vShadow;
    	vShadow = (fMapDepth.x > inShadow.z) ? 0.0f : fMapDepth.y;
	vColor *= (1.0f-vShadow);
	return vColor;

}

