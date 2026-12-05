float3 vLightPointPos3;
float4 vLightPointAttenuation3;
float4 vLightPointColor3;
float4 vLightPointAmbient3;

void fLightPointDiffuse3(	in float3 vPos : r_Pos,
							in float3 vInNormal : r_Normal,
							in float4 vInDiffuse : r_Diffuse,
							out float4 vOutDiffuse : r_Diffuse )
{
	float3 vLightDir = vLightPointPos3 - vPos;
	float fD = length(vLightDir);
	float fAtten  = 1/( vLightPointAttenuation3.x + vLightPointAttenuation3.y*fD + 
						vLightPointAttenuation3.z*fD*fD);
	fAtten = fAtten * max(0,dot(normalize(vLightDir),vInNormal));
	vOutDiffuse = vInDiffuse + vLightPointAmbient3 + fAtten * vLightPointColor3;
}

vertexfragment fsh_light_point_diffuse3 = compile_fragment vs_2_0 fLightPointDiffuse3();
