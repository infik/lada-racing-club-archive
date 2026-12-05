//
// .dat

void f_fsh_line2_final(		in float4 inPos		: r_Pos,
							in float4 inColor	: r_Diffuse,
							in float2 inUv0		: r_Uv0,
							out float4 vPos		: POSITION0,
							out float2 vUv0		: TEXCOORD0,
							out float4 vColor	: COLOR)
{
	vPos = inPos;
	vUv0 = inUv0;
	vColor = inColor;
	
}

vertexfragment fsh_line2_final = compile_fragment vs_2_0 f_fsh_line2_final();