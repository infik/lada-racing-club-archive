//------------------------------------
float4x4 worldView : WorldView;
float4x4 proj : Projection;


texture envMapL16Texture
<
	string ResourceType = "CUBE";
>;

texture envMapRGBTexture
<
	string ResourceType = "CUBE";
>;


//------------------------------------
struct vertexInput {
    float3 position		: POSITION;
    float3 normal		: NORMAL;
};

struct vertexOutput {
    float4 hPosition	: POSITION;
    float3 texCoord		: TEXCOORD0;
};


//------------------------------------
vertexOutput VS_EnvCube(vertexInput IN) 
{
    vertexOutput OUT;
    float3 viewPosition = mul(IN.position, worldView);
    OUT.hPosition = mul(float4(viewPosition, 1.0), proj);
    OUT.texCoord = normalize(IN.position);
    return OUT;
}


//------------------------------------
sampler EnvMapL16Sampler = sampler_state 
{
    texture = <envMapL16Texture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

sampler EnvMapRGBSampler = sampler_state 
{
    texture = <envMapRGBTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	AddressU = clamp;
	AddressV = clamp;
	AddressW = clamp;
};

//-----------------------------------

float4 PS_EnvCube( vertexOutput IN): COLOR
{
	float lc = texCUBE(EnvMapL16Sampler, IN.texCoord).r;
	float3 cm = texCUBE(EnvMapRGBSampler, IN.texCoord);
	float3 rgb = cm * hdrGetLum(lc);

	float4 res;
	res.rgb = rgb;
	res.a = 1.0f;
	return res;
}


//-----------------------------------
technique EnvCube_SM2
{
    pass p0 
    {
		cullmode = none;
		ZEnable = false;
		ZWriteEnable = false;

		VertexShader = compile vs_2_0 VS_EnvCube();
		PixelShader  = compile ps_2_0 PS_EnvCube();
    }
}
