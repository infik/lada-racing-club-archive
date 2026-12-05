float3 vLightDirDirection1;
float4 vLightDirColor1;
float4 vLightDirAmbient1;

void fLightDirDiffuse1(	in float3 vInNormal : r_Normal,
						in float4 vInDiffuse : r_Diffuse,
						out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse + vLightDirAmbient1 + 
					max(dot(vInNormal,vLightDirDirection1),1) * vLightDirColor1;
}

vertexfragment fsh_light_dir_diffuse1 = compile_fragment vs_2_0 fLightDirDiffuse1();
