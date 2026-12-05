#include "lib/common.fxh"
#include "lib/common_HDR.fxh"
#include "lib/lighting.fxh"


float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.1f;

float3 windowDiffColor = float3(0.2, 0.2, 0.2);

texture	EnvMapRGB
<
>;

texture	EnvMapL16
<
>;

samplerCUBE	sampEnvMapRGB = sampler_state
{
	Texture = <EnvMapRGB>;
	MaxAnisotropy = 16;
	MagFilter = ANISOTROPIC;
	MinFilter = ANISOTROPIC;
	MipFilter = LINEAR;
};

samplerCUBE	sampEnvMapL16 = sampler_state
{
	Texture = <EnvMapL16>;
	MagFilter = LINEAR;
	MinFilter = LINEAR;
	MipFilter = LINEAR;
};

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float3	Normal 		: NORMAL;
	float2	TextureUV 	: TEXCOORD0;	
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float3	Normal	 : TEXCOORD1;
	float3	ViewVec  : TEXCOORD2;
	float2	TextureUV: TEXCOORD0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;

	float3 worldPos = mul(World, input.Position).xyz;
	float3 worldNorm = mul(WorldIT, input.Normal);

	float3 Nn = normalize(worldNorm);
	float3 V = ViewIT[3].xyz - worldPos;
	//float3 V = mul(ViewI, -mul(WorldView(), input.Position).xyz);
	
	output.Position = mul(WorldViewProjection(), input.Position);//float4(worldPos, 1.0f));
	output.Normal   = Nn;
	output.ViewVec	= V;
	output.TextureUV= input.TextureUV;
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	float3 Nn = normalize(input.Normal);
	float3 Vn = normalize(input.ViewVec);

	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float fresnel = GetFresnel(reflectivity, v_dot_n);

	float3 VRn = reflect(-Vn, Nn);
	float3 reflectColor = hdrDecodeRGB_L16(texCUBE(sampEnvMapRGB, VRn), texCUBE(sampEnvMapL16, VRn).r).rgb;

	float3 windowColor = lerp(windowDiffColor, reflectColor, fresnel);

	float3 diffColor = DiffuseLight(vSunDirection, vSunColor, input.Normal) +
							   AmbientLight(vSunColor);
							   
	float4 baseColor = tex2D(sampDiffuse, input.TextureUV);
	baseColor.rgb *= diffColor;
	
	
	pColor.rgb = lerp(windowColor, baseColor.rgb, baseColor.a);
	pColor.a = 1.0f;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
		ZWriteEnable     = true;
		ZEnable		     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}
