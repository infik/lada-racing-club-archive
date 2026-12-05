#include "common.fxh"
#include "common_HDR_LM.fxh"
//#include "asphalt_common.fxh"

//------------------------------------

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;


float LightenCoef = 1.0f;


//------------------------------------

texture BaseTexture : TEX0
<
	string ResourceName = "asphalt_base.tga";
	string ResourceType = "2D";
>;

shared texture ReflectTexture : ENVMAP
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

samplerCUBE ReflectSampler = sampler_state
{
	Texture = <ReflectTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};


//--------------------------------------------

struct vertexInput {
    float3 Position		: POSITION;
    float2 UVBase		: TEXCOORD0;
    float2 UVLMap		: TEXCOORD1;
    float3 Normal		: NORMAL;
};

struct vertexOutput {
	float4 hpos : POSITION;
	float2 UVBase : TEXCOORD0;
	float2 UVLMap : TEXCOORD1;
	float3 normVec : TEXCOORD2;
	float3 viewVec : TEXCOORD3;
	float3 lightVec : TEXCOORD4;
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

float4 PS_Mix(float3 diffColor, float3 reflectColor, float mix)
{
	float4 finalColor;
	finalColor.rgb = lerp(diffColor, reflectColor, mix);
	finalColor.a = 1.0f;
	return finalColor;
}

float4 PS_PS2(vertexOutput IN) : COLOR
{
	float4 baseColor = tex2D(BaseSampler, IN.UVBase);

	float3 Nn = normalize (IN.normVec);
	float3 Vn = normalize (IN.viewVec);
	
	//reflect
	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(ReflectSampler, Rn).xyz;
	
	// lightmap
	float3 lmapColor = tex2D(LMapRGBSampler, IN.UVLMap).rgb * hdrGetLum(tex2D(LMapL16Sampler, IN.UVLMap).r) * hdrScale;
	float mid = (lmapColor.r + lmapColor.g + lmapColor.b) / 3;
	float diffColor = (lmapColor + mid) / 2;

	float3 specColor = reflectColor * reflectivity * (1-baseColor.a);

	//final
	return PS_Mix(diffColor * baseColor.rgb, specColor * hdrScale, reflectivity);
}

technique asphalt_ext_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2();
	}
}
