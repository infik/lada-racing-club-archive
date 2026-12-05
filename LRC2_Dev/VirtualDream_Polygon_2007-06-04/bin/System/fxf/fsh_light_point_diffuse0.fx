float3 vLightPointPos0;
float4 vLightPointAttenuation0;
float4 vLightPointColor0;
float4 vLightPointAmbient0;

void fLightPointDiffuse0(	in float3 vPos : r_Pos,
							in float3 vInNormal : r_Normal,
							in float4 vInDiffuse : r_Diffuse,
							out float4 vOutDiffuse : r_Diffuse )
{
	float3 vLightDir = vLightPointPos0 - vPos;
	float fD = length(vLightDir);
	float fAtten  = 1/( vLightPointAttenuation0.x + vLightPointAttenuation0.y*fD + 
						vLightPointAttenuation0.z*fD*fD);
	fAtten = fAtten * max(0,dot(normalize(vLightDir),vInNormal));
	vOutDiffuse = vInDiffuse + vLightPointAmbient0 + fAtten * vLightPointColor0;
}

vertexfragment fsh_light_point_diffuse0 = compile_fragment vs_2_0 fLightPointDiffuse0();
