// 
// .dat

void f_fsh_line2_uv(	in float4 inUv0 : TEXCOORD0,	// x,y = uv, z = age, w - num line
						out float2 vUv0 : r_Uv0 )
{
	vUv0 = inUv0.xy;
}

vertexfragment fsh_line2_uv = compile_fragment vs_2_0 f_fsh_line2_uv();