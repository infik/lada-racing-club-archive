// 
// .dat
sampler2D smpDiffuse : register( s0 );

float4 ps_main(	float2 inDepth : TEXCOORD0,
				float2 vUv0 : TEXCOORD1 ) : COLOR
{
	//return tex2D(smpDiffuse,vUv0);
	float fAlpha = tex2D(smpDiffuse,vUv0).w;
	return float4(inDepth.x,0.5f,0,fAlpha);
}