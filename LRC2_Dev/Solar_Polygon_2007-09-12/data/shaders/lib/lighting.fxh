//--------------------------------------------------------------------------------------
// Lighting calculations

//--------------------------------------------------------------------------------------
float3	DiffuseLight(in float3 vLightDir, in float3 vLightColor, in float3 vNormal)
{
	return	max(dot(-vLightDir, vNormal), 0) * vLightColor;
}

float3 	AmbientLight(in float3 vLightColor)
{
	return	vLightColor * 0.4f;
}
