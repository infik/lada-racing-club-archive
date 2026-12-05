//
// .dat, Ilya Frolov

void f_fsh_line2_color_test(	in float4 inColor	: COLOR0,
								in float  inWeights	: BLENDWEIGHT,
								out float4 vColor	: r_Diffuse )
{

	vColor = inWeights;
	vColor.w  = 1;
}

vertexfragment fsh_line2_color_test = compile_fragment vs_2_0 f_fsh_line2_color_test();