// scroll uv by life for line2
// .dat, Ilya Frolov

float4 vHelper;

void f_fsh_line2_uv_scrolllife(	in float4 inUv0 : TEXCOORD0,		// x,y = uv, z = age, w - num line
								out float2 vUv0 : r_Uv0 )
{
	vUv0.y = inUv0.y;
	vUv0.x = ((inUv0.z-vHelper.x)/(vHelper.y-vHelper.x))*vHelper.z;
}

vertexfragment fsh_line2_uv_scrolllife = compile_fragment vs_2_0 f_fsh_line2_uv_scrolllife();