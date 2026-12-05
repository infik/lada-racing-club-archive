#include "common_HDR.fxh"

texture lmapL16Texture : tex2
<
	string ResourceType = "2D";
>;

texture lmapRGBTexture : tex1
<
	string ResourceType = "2D";
>;

sampler LMapL16Sampler = sampler_state 
{
    texture = <lmapL16Texture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

sampler LMapRGBSampler = sampler_state 
{
    texture = <lmapRGBTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

