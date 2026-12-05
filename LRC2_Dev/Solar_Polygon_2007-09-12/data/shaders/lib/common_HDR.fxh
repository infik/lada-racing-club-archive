float HDRScale : HDRScale = 1.0;
float HDRGamma : HDRGamma = 1.0;

float hdrGetLum(float l)
{
	return (exp2(l * 64.0f) - 1.0f) * HDRScale;
}

float3 hdrDecodeRGBE8(in float4 rgbe)
{
	float fExp = rgbe.a * 255 - 128;
	return rgbe.rgb * (exp2(fExp) * HDRScale);
}

float4 hdrDecodeRGB_L16(float4 base, float l16)
{
	return float4(base.rgb * hdrGetLum(l16), base.a);
}
