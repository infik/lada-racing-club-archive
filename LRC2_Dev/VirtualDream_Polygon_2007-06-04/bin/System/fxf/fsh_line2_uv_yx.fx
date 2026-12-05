// 
// .dat

void f_fsh_line2_uv_yx(	in float4 inUv0 : TEXCOORD0,	// x,y = uv, z = age, w - num line
						out float2 vUv0 : r_Uv0 )
{
	vUv0 = inUv0.yx;
}

vertexfragment fsh_line2_uv_yx = compile_fragment vs_2_0 f_fsh_line2_uv_yx();