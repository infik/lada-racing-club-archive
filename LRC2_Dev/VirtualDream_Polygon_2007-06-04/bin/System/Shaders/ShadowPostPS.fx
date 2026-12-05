// 
// .dat

sampler2D smpShadowMap : register(s0);
sampler2D smpBorder : register(s1);
sampler2D smpMiniShadowMap : register(s2);

void ps_main(	in	float2 inUv : TEXCOORD0,
				out	float4 vColor : COLOR)
{
	vColor = tex2D(smpShadowMap, inUv);
	//vColor = min(tex2D(smpMiniShadowMap, inUv),tex2D(smpShadowMap, inUv));
	vColor.y = tex2D(smpBorder, inUv).x*0.5f;
}