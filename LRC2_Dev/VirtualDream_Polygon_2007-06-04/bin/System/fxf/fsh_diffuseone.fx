//
// .dat

void fDiffuseone( out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = float4(1,1,1,1);
}

vertexfragment fsh_diffuseone = compile_fragment vs_2_0 fDiffuseone();
