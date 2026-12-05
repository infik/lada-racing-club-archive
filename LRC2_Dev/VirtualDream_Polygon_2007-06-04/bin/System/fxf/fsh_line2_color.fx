//
// .dat

void f_fsh_line2_color(	in float4 inColor	: COLOR0,
						out float4 vColor	: r_Diffuse )
{
	vColor = inColor;
}

vertexfragment fsh_line2_color = compile_fragment vs_2_0 f_fsh_line2_color();