float3 vLightPointPos2;
float4 vLightPointAttenuation2;
float4 vLightPointColor2;
float4 vLightPointAmbient2;

void fLightPointDiffuse2(	in float3 vPos : r_Pos,
							in float3 vInNormal : r_Normal,
							in float4 vInDiffuse : r_Diffuse,
							out float4 vOutDiffuse : r_Diffuse )
{
	float3 vLightDir = vLightPointPos2 - vPos;
	float fD = length(vLightDir);
	float fAtten  = 1/( vLightPointAttenuation2.x + vLightPointAttenuation2.y*fD + 
						vLightPointAttenuation2.z*fD*fD);
	fAtten = fAtten * max(0,dot(normalize(vLightDir),vInNormal));
	vOutDiffuse = vInDiffuse + vLightPointAmbient2 + fAtten * vLightPointColor2;
}

vertexfragment fsh_light_point_diffuse2 = compile_fragment vs_2_0 fLightPointDiffuse2();
