float4 vGlobalAmbientColor;

void fLigntGlobalAmbient(	out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vGlobalAmbientColor;
}

vertexfragment fsh_light_globalambient = compile_fragment vs_2_0 fLigntGlobalAmbient();
