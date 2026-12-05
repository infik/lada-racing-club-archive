#include "common.fxh"
#include "common_HDR.fxh"

float3 diff1Color
<
    string UIName = "Diffuse1 Color";
	string UIWidget = "Color";
> = {-1.0f, -1.0f, -1.0f};

texture DiffuseTexture : TEX0
<
	string ResourceName = "default_color.dds";
	string ResourceType = "2D";
>;

float shininess
<
    string UIName = "Specular Power";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 16.0f;

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;

float3 RoughnessParams = {0.3f, 0.3f, 0.3f};

sampler2D DiffuseSampler = sampler_state
{
	Texture = <DiffuseTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct a2v 
{
    float4 pos			: POSITION;
	float3 normal		: NORMAL;
    float4 color		: COLOR0;
	float2 uv			: TEXCOORD0;
};

struct v2f
{
	float4 hpos		    : POSITION;
    float2 uv		    : TEXCOORD0;
    float4 normal		: TEXCOORD1;
    float3 pos			: TEXCOORD2;
};


v2f VSMain(a2v IN)
{
    v2f OUT;
	OUT.hpos = mul(float4(IN.pos.xyz, 1.0), WORLDVIEWPROJECTION);

	OUT.uv		= IN.uv;
	OUT.normal	= mul(IN.normal, WORLDINVERSETRANSPOSE);
	OUT.pos		= mul(IN.pos, WORLD).xyz;

	return OUT;
}

float4 PSMain(v2f IN) : COLOR
{	
	float4 baseColor = tex2D(DiffuseSampler, IN.uv);

	if (0.0f < diff1Color[0])
	   baseColor = float4(diff1Color, 1.0f);
	   
	float3 N = normalize(IN.normal.xyz);
    float3 L = normalize(VMAINLIGHTDIR.xyz);
	float3 E = normalize(ViewI[3].xyz - IN.pos);

    float4 cookColor = float4(GetCookTorrance(N, E, -L, RoughnessParams), 1.0f);

	float NdotL = max(0.0f, dot(N, -L));

 	float4 diffColor = float4(VMAINLIGHTDIFFUSE.rgb * NdotL, 1.0f);
 	float4 ambColor = float4(VMAINLIGHTAMBIENT.rgb, 1.0f);

 	return baseColor * (0.8f * cookColor + 0.2f * diffColor + 0.3f * ambColor) * hdrScale;
}

technique MainTech
{
	pass p0
	{		
		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();

		AlphaBlendEnable = false;
	}
}

technique DoubleSide
{
	pass p0
	{		
		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();

		AlphaBlendEnable = false;
		CullMode = None;
	}
}

technique DoubleAlphaTest
{
	pass p0
	{		
		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();

		AlphaBlendEnable = false;
		AlphaTestEnable = true;
		CullMode = None;
		AlphaRef = 132;
		AlphaFunc = Greater;
	}
}