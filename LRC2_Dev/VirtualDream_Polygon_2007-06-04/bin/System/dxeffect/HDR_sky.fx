//
float4x4 worldViewProj : WorldViewProjection;
float4x4 worldView : WorldView;

texture baseTexture : tex0
<
	string ResourceType = "2D";
>;

float hdrScale : HDRScale = 1.0;
float hdrGamma : HDRGamma = 1.0;

//------------------------------------
struct vertexInput {
    float3 position		: POSITION;
    float3 normal		: NORMAL;
    float2 texCoordBase	: TEXCOORD0;
};

struct vertexOutput {
    float4 hPosition	: POSITION;
    float2 texCoordBase	: TEXCOORD0;
};

vertexOutput VS_Geom_Lighted(vertexInput IN) 
{
    vertexOutput OUT;
    OUT.hPosition = mul( float4(IN.position.xyz , 1.0) , worldViewProj);
    OUT.texCoordBase = IN.texCoordBase;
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

//-----------------------------------
float hdrGetLum(float l)
{
//	float ls = (exp2(l*64) - 1.0f)*hdrScale;
	float ls = log(l + 1) * hdrScale;
//	float ls = l * hdrScale;
	return pow(ls, hdrGamma);
}

float4 PS_Geom_Lighted( vertexOutput IN): COLOR
{
	float4 baseColor = tex2D(BaseSampler, IN.texCoordBase);
	float inLum = (baseColor.r + baseColor.g + baseColor.b) / 3;
	float4 resColor;
	resColor.rgb = baseColor * hdrGetLum(inLum);
	resColor.a = baseColor.a;
	return resColor;
}

//-----------------------------------

technique LMGeom_Lighted
{
    pass p0
    {
	ZEnable = true;
	ZWriteEnable = false;
	FogEnable = false;
	VertexShader = compile vs_2_0 VS_Geom_Lighted();
	PixelShader  = compile ps_2_0 PS_Geom_Lighted();
    }
}
