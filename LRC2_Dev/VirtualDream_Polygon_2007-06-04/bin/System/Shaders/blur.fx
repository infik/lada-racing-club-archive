sampler2D smpTex : register( s0 );

float3 vTexSize;

void ps_main(	in float2 vUv0 : TEXCOORD0,
				out float4 vColor : COLOR )
{
	vColor = 0;
	vColor += tex2D(smpTex,vUv0+vTexSize.xy);
	vColor += tex2D(smpTex,vUv0+vTexSize.xy*2);
	vColor += tex2D(smpTex,vUv0-vTexSize.xy);
	vColor += tex2D(smpTex,vUv0-vTexSize.xy*2);
	vColor *= vTexSize.z;
}