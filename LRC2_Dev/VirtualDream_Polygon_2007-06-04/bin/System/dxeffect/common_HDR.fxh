shared float hdrScale : HDRScale = 1.0;
shared float hdrGamma : HDRGamma = 1.0;

float hdrGetLum(float l)
{
	float ls = (exp2(l * 64.0f) - 1.0f);
	return pow(ls, hdrGamma);
}
