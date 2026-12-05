#include "common_HDR_LM.fxh"

float4x4 worldViewProj : WorldViewProjection;
float4x4 worldView : WorldView;

float3 diffuseColor : Diffuse = {1.0f, 1.0f, 1.0f};


texture baseTexture : tex0
<
	string ResourceType = "2D";
>;

//------------------------------------
struct vertexInput {
    float3 position		: POSITION;
    float3 normal		: NORMAL;
    float2 texCoordBase	: TEXCOORD0;
    float2 texCoordLMap : TEXCOORD1;
};

struct vertexOutput {
    float4 hPosition	: POSITION;
    float3 diffColor	: COLOR0;
    float2 texCoordBase	: TEXCOORD0;
    float2 texCoordLMap : TEXCOORD1;
};

vertexOutput VS_LMGeom_Lighted(vertexInput IN) 
{
    vertexOutput OUT;
    OUT.hPosition = mul( float4(IN.position.xyz , 1.0) , worldViewProj);
    OUT.texCoordBase = IN.texCoordBase;
    OUT.texCoordLMap = IN.texCoordLMap;
    OUT.diffColor = diffuseColor;
    return OUT;
}


//------------------------------------
sampler BaseSampler = sampler_state 
{
    texture = <baseTexture>;
    AddressU  = WRAP;        
    AddressV  = WRAP;
    AddressW  = WRAP;
    MIPFILTER = LINEAR;
    MINFILTER = LINEAR;
    MAGFILTER = LINEAR;
};

float4 PS_LMGeom_Lighted( vertexOutput IN): COLOR
{
	float4 baseColor = tex2D(BaseSampler, IN.texCoordBase);
	float3 lmapColor = tex2D(LMapRGBSampler, IN.texCoordLMap).rgb * hdrGetLum(tex2D(LMapL16Sampler, IN.texCoordLMap).r) * hdrScale;

	float mid = (lmapColor.r + lmapColor.g + lmapColor.b) / 3;
	lmapColor = (lmapColor + mid) / 2;

	float4 resColor;
	resColor.rgb = baseColor.rgb * lmapColor * IN.diffColor;
	resColor.a = baseColor.a;
	return resColor;
}

//-----------------------------------

technique LMGeom_Lighted
{
    pass p0
    {
		VertexShader = compile vs_2_0 VS_LMGeom_Lighted();
		PixelShader  = compile ps_2_0 PS_LMGeom_Lighted();
    }
}
