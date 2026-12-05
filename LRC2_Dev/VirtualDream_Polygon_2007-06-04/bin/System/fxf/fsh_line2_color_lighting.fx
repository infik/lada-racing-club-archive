// set color by life for lighting
// .dat

float4 vHelper;
float4 vAnim;

void f_fsh_line2_color_lighting(	in float4 inColor	: COLOR0,
									in float4 inUv0		: TEXCOORD0,// x,y = uv, z = age, w - num line
									out float4 vColor	: r_Diffuse )
{
	vColor = inColor;
	float2 fRange;
	fRange[0] = inUv0.w*vAnim.x;
	fRange[1] = inUv0.w*vAnim.x+vAnim.y;
	if(vHelper.w >= fRange[1]) vColor = 0;
	if(vHelper.w <= fRange[0]) vColor = 0;
}

vertexfragment fsh_line2_color_lighting = compile_fragment vs_2_0 f_fsh_line2_color_lighting();