void fDiffuse2x(	in float4 vInDiffuse : r_Diffuse,
					out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse * 2;
}

vertexfragment fsh_diffuse2x = compile_fragment vs_2_0 fDiffuse2x();
