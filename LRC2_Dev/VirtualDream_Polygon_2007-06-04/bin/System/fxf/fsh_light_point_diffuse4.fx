float3 vLightPointPos4;
float4 vLightPointAttenuation4;
float4 vLightPointColor4;
float4 vLightPointAmbient4;

void fLightPointDiffuse4(	in float3 vPos : r_Pos,
							in float3 vInNormal : r_Normal,
							in float4 vInDiffuse : r_Diffuse,
							out float4 vOutDiffuse : r_Diffuse )
{
	float3 vLightDir = vLightPointPos4 - vPos;
	float fD = length(vLightDir);
	float fAtten  = 1/( vLightPointAttenuation4.x + vLightPointAttenuation4.y*fD + 
						vLightPointAttenuation4.z*fD*fD);
	fAtten = fAtten * max(0,dot(normalize(vLightDir),vInNormal));
	vOutDiffuse = vInDiffuse + vLightPointAmbient4 + fAtten * vLightPointColor4;
}

vertexfragment fsh_light_point_diffuse4 = compile_fragment vs_2_0 fLightPointDiffuse4();
