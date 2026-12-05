// 
// .dat
sampler2D smpDiffuse : register( s0 );

float4 ps_main(	in float4 vVertexColor : COLOR, in float2 inUv0 : TEXCOORD0) : COLOR
{
	float2 uv;
	uv = saturate(inUv0);	
	float4 vColor =  tex2D(smpDiffuse,uv);
	vColor *= vVertexColor;
	return vColor;

}

