shared float hdrScale : HDRScale = 0.7;
shared float hdrGamma : HDRGamma = 1.0;

float hdrGetLum(float l)
{
	return (exp2(l * 64.0f) - 1.0f) * hdrScale;
}

float3 hdrDecodeRGBE8(in float4 rgbe)
{
	float fExp = rgbe.a * 255 - 128;
	return rgbe.rgb * (exp2(fExp) * hdrScale);
}
