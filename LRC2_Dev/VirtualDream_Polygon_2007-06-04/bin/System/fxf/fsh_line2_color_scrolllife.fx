// set color by life for line2
// .dat

float4 vHelper;


void f_fsh_line2_color_scrolllife(	in float4 inColor	: COLOR0,
									in float4 inUv0		: TEXCOORD0,// x,y = uv, z = age, w - num line
									out float4 vColor	: r_Diffuse )
{
	vColor = inColor;
	if(vHelper.x >= inUv0.z) vColor = 0;
	if(vHelper.y <= inUv0.z) vColor = 0;
}

vertexfragment fsh_line2_color_scrolllife = compile_fragment vs_2_0 f_fsh_line2_color_scrolllife();