float3 vLightPointPos1;
float4 vLightPointAttenuation1;
float4 vLightPointColor1;
float4 vLightPointAmbient1;

void fLightPointDiffuse1(	in float3 vPos : r_Pos,
							in float3 vInNormal : r_Normal,
							in float4 vInDiffuse : r_Diffuse,
							out float4 vOutDiffuse : r_Diffuse )
{
	float3 vLightDir = vLightPointPos1 - vPos;
	float fD = length(vLightDir);
	float fAtten  = 1/( vLightPointAttenuation1.x + vLightPointAttenuation1.y*fD + 
						vLightPointAttenuation1.z*fD*fD);
	fAtten = fAtten * max(0,dot(normalize(vLightDir),vInNormal));
	vOutDiffuse = vInDiffuse + vLightPointAmbient1 + fAtten * vLightPointColor1;
}

vertexfragment fsh_light_point_diffuse1 = compile_fragment vs_2_0 fLightPointDiffuse1();
