// 
// .dat
sampler2D smpTex : register( s0 );


float4 ps_main(	float2 inDepth : TEXCOORD0,
				float2 inUV : TEXCOORD1 ) : COLOR
{
	float fAlpha = tex2D(smpTex,inUV).w;
	return float4(inDepth.x,0.5f,0,fAlpha);
}