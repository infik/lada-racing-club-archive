float3 vLightDirDirection2;
float4 vLightDirColor2;
float4 vLightDirAmbient2;

void fLightDirDiffuse2(	in float3 vInNormal : r_Normal,
						in float4 vInDiffuse : r_Diffuse,
						out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse + vLightDirAmbient2 + 
					max(dot(vInNormal,vLightDirDirection2),0) * vLightDirColor2;
}

vertexfragment fsh_light_dir_diffuse2 = compile_fragment vs_2_0 fLightDirDiffuse2();
