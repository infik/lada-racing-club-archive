sampler2D smpFoam : register( s0 );
sampler2D smpFoamAlpha : register( s1 );
	
void ps_main(	in float2 vUv0 : TEXCOORD0,
				in float2 vUv1 : TEXCOORD1,
				in float2 vUv2 : TEXCOORD2,
				in float4 inColor : COLOR,
				out float4 vColor : COLOR )
{
	vColor = inColor*(tex2D(smpFoam,vUv0)+tex2D(smpFoam,vUv1))/1.5;
	vColor.w *= tex2D(smpFoamAlpha,vUv2).x;
	//vColor = tex2D(smpFoamAlpha,vUv2);
}