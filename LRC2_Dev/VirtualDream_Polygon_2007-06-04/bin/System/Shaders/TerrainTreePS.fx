// 
// .dat
sampler2D smpDiffuse : register( s0 );


float4 ps_main(	in float4 vVertexColor : COLOR,	
				in float2 inUv0 : TEXCOORD0 ) : COLOR
{	
	float4 vColor =  tex2D(smpDiffuse,inUv0);
	if(vColor.w < 0.1f) vColor.w = 0;
	vColor = vColor*vVertexColor;
	return vColor;
}

