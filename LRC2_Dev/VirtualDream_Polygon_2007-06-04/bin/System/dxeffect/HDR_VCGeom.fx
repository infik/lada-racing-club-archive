//
float4x4 worldViewProj : WorldViewProjection;
float4x4 worldView : WorldView;

float3 diffuseColor : Diffuse = {1.0f, 1.0f, 1.0f};

texture baseTexture
<
	string ResourceType = "2D";
>;

float hdrScale : HDRScale = 1.0;
float hdrGamma : HDRGamma = 1.0;

//------------------------------------
struct vertexInput {
    float3 position		: POSITION;
    float3 normal		: NORMAL;
    float2 texCoordBase		: TEXCOORD0;
    float4 vtxColorRGBE		: DIFFUSE;    
};

struct vertexOutput {
    float4 hPosition	: POSITION;
    float2 texCoordBase	: TEXCOORD0;
    float3 diffColor    : COLOR0;
};

//------------------------------------
float3 DecodeRGBE8( in float4 rgbe )
{
	float3 vDecoded;

    // Retrieve the shared exponent
	float fExp = rgbe.a * 255 - 128;
	
	// Multiply through the color components
	vDecoded = rgbe.rgb * (exp2(fExp) * hdrScale);
	
	return pow(vDecoded, hdrGamma);
}

vertexOutput VS_VCGeom_Lighted(vertexInput IN) 
{
    vertexOutput OUT;
    OUT.hPosition = mul( float4(IN.position.xyz , 1.0) , worldViewProj);
    OUT.texCoordBase = IN.texCoordBase;
    
    OUT.diffColor = DecodeRGBE8(IN.vtxColorRGBE);// * diffuseColor;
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
float4 PS_VCGeom( vertexOutput IN): COLOR
{
	float4 baseColor = tex2D(BaseSampler, IN.texCoordBase);

	float4 resColor;
	resColor.rgb = baseColor.rgb * IN.diffColor;
	resColor.a = baseColor.a;
	return resColor;
}


technique VCGeom_Lighted
{
    pass p0
    {
		VertexShader = compile vs_2_0 VS_VCGeom_Lighted();
		PixelShader  = compile ps_2_0 PS_VCGeom();
    }
}
