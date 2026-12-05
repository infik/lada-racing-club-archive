// 
// .dat

sampler2D smpShadowMap : register(s0);
sampler2D smpBorder : register(s1);
sampler2D smpMiniShadowMap : register(s2);

void ps_main(	in	float2 inUv : TEXCOORD0,
				out	float4 vColor : COLOR)
{
	vColor = tex2D(smpShadowMap, inUv);
	vColor.y += (1-tex2D(smpBorder, inUv).x);
}