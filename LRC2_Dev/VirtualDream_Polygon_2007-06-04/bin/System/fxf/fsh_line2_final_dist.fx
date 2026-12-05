//
// .dat

void f_fsh_line2_final_dist(in float4 inPos			: r_Pos,
							in float4 inColor		: r_Diffuse,
							in float2 inUv0			: r_Uv0,
							out float4 vPos			: POSITION0,
							out float2 vUv0			: TEXCOORD0,
							out float2 vScreenPos	: TEXCOORD1,
							out float4 vColor		: COLOR)
{
	vPos = inPos;
	vUv0 = inUv0;
	vColor = inColor;
	
	vScreenPos.x = ((vPos.x/vPos.w) + 1)/2;
	vScreenPos.y = 1-(((vPos.y/vPos.w) + 1)/2);	
}

vertexfragment fsh_line2_final_dist = compile_fragment vs_2_0 f_fsh_line2_final_dist();