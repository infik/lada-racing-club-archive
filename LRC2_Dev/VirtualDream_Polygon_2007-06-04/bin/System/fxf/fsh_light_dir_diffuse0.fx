float3 vLightDirDirection0;
float4 vLightDirColor0;
float4 vLightDirAmbient0;

void fLightDirDiffuse0(	in float3 vInNormal : r_Normal,
						in float4 vInDiffuse : r_Diffuse,
						out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse + vLightDirAmbient0 + 
					max(dot(vInNormal,vLightDirDirection0),0) * vLightDirColor0;
}

vertexfragment fsh_light_dir_diffuse0 = compile_fragment vs_2_0 fLightDirDiffuse0();
