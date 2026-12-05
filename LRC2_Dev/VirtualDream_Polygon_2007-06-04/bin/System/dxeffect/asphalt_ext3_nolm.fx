#include "common.fxh"
//#include "asphalt_common.fxh"

//------------------------------------
float glossiness
<
    string UIName = "Glossiness";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 1.0f;

float specLevel_asphalt
<
    string UIName = "Specular level (asphalt)";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;

float specLevel_water
<
    string UIName = "Specular level (water)";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 1.0f;


float specPower_asphalt
<
    string UIName = "Specular power (asphalt)";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 1024.0f;
> = 32.0f;

float specPower_water
<
    string UIName = "Specular power (water)";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 1024.0f;
> = 128.0f;

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;


float overbrigth
<
    string UIName =  "Overbrigth";
    string UIWidget = "slider";
    half UIMin = 1.0;
    half UIMax = 4.0;
    half UIStep = 0.1;
> = 1.0f;

float2 texScale
<
> = (0.1f, 0.1f);

float LightenCoef = 1.0f;

float hdrScale : HDRScale = 1.0;
float hdrGamma : HDRGamma = 1.0;

//------------------------------------

texture BaseTexture : TEX0
<
	string ResourceName = "asphalt_base.tga";
	string ResourceType = "2D";
>;

texture LightMapRGB : tex1
<
	string ResourceType = "2D";
>;

texture LightMapL16 : tex2
<
	string ResourceType = "2D";
>;

texture SpecularTexture : TEX3
<
	string ResourceName = "asphalt_base.tga";
	string ResourceType = "2D";
	
>;

texture ReflectTexture : ENVMAP
<
	string ResourceName = "default_reflection.dds";
	string ResourceType = "CUBE";
>;

sampler2D BaseSampler = sampler_state
{
	Texture = <BaseTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler LMapRGBSampler = sampler_state 
{
    texture = <LightMapRGB>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

sampler LMapL16Sampler = sampler_state 
{
    texture = <LightMapL16>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

sampler2D SpecularSampler = sampler_state
{
	Texture = <SpecularTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

samplerCUBE ReflectSampler = sampler_state
{
	Texture = <ReflectTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};


float GetShininess()
{
	return specPower_water;
}

float4 PS_Mix(float3 diffColor, float3 reflectColor, float mix, float3 specColor, float gloss)
{
	float4 finalColor;
	finalColor.rgb = lerp(diffColor, reflectColor, mix) + specColor * gloss;
	finalColor.a = 1.0f;
	return finalColor;
}

//--------------------------------------------

struct vertexInput {
    float3 Position		: POSITION;
    float2 UVBase		: TEXCOORD0;
    float2 UVLMap		: TEXCOORD1;
    float2 UVDirt		: TEXCOORD2;
    float3 Normal		: NORMAL;
};

struct vertexOutput {
	float4 hpos : POSITION;
	float2 UVBase : TEXCOORD0;
	float2 UVLMap : TEXCOORD1;
	float2 UVDirt : TEXCOORD2;
	float3 normVec : TEXCOORD3;
	float3 viewVec : TEXCOORD4;
	float3 lightVec : TEXCOORD5;
};

vertexOutput VS_PS2(vertexInput IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, V, Ln;
	VS_GetWorldNVunL(Position, IN.Normal, Nn, V, Ln);
	
	vertexOutput OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.UVBase = IN.UVBase;
	OUT.UVLMap = IN.UVLMap;
	OUT.UVDirt.x = IN.UVDirt.x * 0.01f;//texScale.x;
	OUT.UVDirt.y = IN.UVDirt.y * 0.01f;//texScale.y;
	OUT.normVec = Nn;
	OUT.viewVec = V;
	OUT.lightVec = Ln;
	return OUT;
}

float3 modifyLighten (float3 inColor, float LightenVal)
{
	float LC = (LightenVal - float3(0.5f, 0.5f, 0.5f)) * LightenCoef;
	return inColor + LC;
}

//-----------------------------------
float hdrGetLum(float l)
{
	float ls = (exp2(l * 64.0f) - 1.0f) * hdrScale;
	return pow(ls, hdrGamma);
}

float4 PS_PS2(vertexOutput IN) : COLOR
{
	float4 baseColor = tex2D(BaseSampler, IN.UVBase);
	float4 c = tex2D(SpecularSampler, IN.UVDirt.xy);
	float gloss = glossiness * c.w;
//	baseColor.rgb = modifyLighten (baseColor, c.rgb);

	float3 Nn = normalize (IN.normVec);
	float3 Vn = normalize (IN.viewVec);
	//reflect
	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(ReflectSampler, Rn).xyz;
	float fresnel = GetFresnel(reflectivity, Nn, Vn);
//	return float4 (reflectColor.xyz, 1);

	// lightmap
//	float3 lmapColor = tex2D(LMapRGBSampler, IN.UVLMap).rgb * hdrGetLum(tex2D(LMapL16Sampler, IN.UVLMap).r);
//	float mid = (lmapColor.r + lmapColor.g + lmapColor.b) / 3;
//	float diffColor = (lmapColor + mid) / 2;

	//specular
	float specLevel = lerp(specLevel_asphalt, specLevel_water, gloss);
	float specPower = lerp(specPower_asphalt, specPower_water, gloss);
	
	float3 specColor = GetSpecular(Nn, Vn, IN.lightVec, specPower);
	specColor *= overbrigth;

	//final
//	return baseColor;
//	return PS_Mix(baseColor.rgb, reflectColor, gloss * fresnel, specColor, specLevel);	
	return PS_Mix(baseColor.rgb, reflectColor * hdrScale, gloss * fresnel, specColor, specLevel);
}

technique asphalt_ext_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2();
	}
}
