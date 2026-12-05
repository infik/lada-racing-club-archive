float4 vGlobalAmbientColor;

void fLigntInit(	out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vGlobalAmbientColor;
}

vertexfragment fsh_light_init = compile_fragment vs_2_0 fLigntInit();
