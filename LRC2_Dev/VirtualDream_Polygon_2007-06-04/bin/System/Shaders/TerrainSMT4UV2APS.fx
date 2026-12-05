// .dat
sampler2D smpBrush0 : register( s0 );
sampler2D smpBrush1 : register( s1 );
sampler2D smpBrush2 : register( s2 );
sampler2D smpBrush3 : register( s3 );
sampler2D smpShadowMap : register( s4 );

//float4 ps_main(	in float4 vVertexColor : COLOR,	in float2 inUv0 : TEXCOORD0 , in float2 inUv1 : TEXCOORD1) : COLOR
float4 ps_main(	in float4 vVertexColor : COLOR,	in float4 vDifColor : COLOR1,	in float2 inUv0 : TEXCOORD0 , in float2 inUv1 : TEXCOORD1,
	float2 ShadowTexC : TEXCOORD3, float4 inShadow : TEXCOORD4 ) : COLOR
{	
	float4 vColor0 =  tex2D(smpBrush0,inUv0);
	float4 vColor1 =  tex2D(smpBrush1,inUv0);
	float4 vColor2 =  tex2D(smpBrush2,inUv0);
	float4 vColor3 =  tex2D(smpBrush3,inUv1);

	float fAlpha = vColor3.w;

	float4 vColorT = vColor0*(1.0f-vVertexColor.y) + vColor1*vVertexColor.y;
	float4 vColorTT = vColorT*(1.0f-vVertexColor.x) + vColor2*vVertexColor.x;
	float4 vColor = vColorTT*(1.0f-fAlpha) + vColor3*fAlpha;
	//return vColor;
	//vColor *= intense.x;
	vColor *= vDifColor;

	float4 fMapDepth = tex2D( smpShadowMap, ShadowTexC );   
    	float vShadow;
    	vShadow = (fMapDepth.x > inShadow.z) ? 0.0f : fMapDepth.y;
	vColor *= (1.0f-vShadow);
	return vColor;
}
