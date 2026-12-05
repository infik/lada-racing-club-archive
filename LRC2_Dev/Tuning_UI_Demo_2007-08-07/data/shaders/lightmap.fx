#include	"lib/common.fxh"
#include	"lib/common_HDR.fxh"
#include	"lib/diffuse.fxh"
#include	"lib/lightmap.fxh"
#include	"lib/lighting.fxh"
#include	"lib/color_systems.fxh"

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float3	Normal 		: NORMAL;
	float2	TextureUV 	: TEXCOORD0;
	float2	LightmapUV	: TEXCOORD1;
	float4	VertexColor : COLOR;
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float3	Normal	 : TEXCOORD2;
	float2	TextureUV: TEXCOORD0;
	float2	LightmapUV: TEXCOORD1;
	float4	Color	 : COLOR0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	output.Position = mul(WorldViewProjection(), input.Position);
	output.Normal   = mul(WorldIT, input.Normal);
	output.TextureUV= input.TextureUV;
	output.LightmapUV= input.LightmapUV;
	output.Color 	= input.VertexColor * ObjectColor;
	
	return	output;
}

//float hdrGetLum(float l)
//{
//	float hdrGamma = 1;//0.2f;
//	float ls = (exp2(l * 64.0f) - 1.0f);
//	return pow(ls, hdrGamma);
//}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
	float3	lightMapColor = tex2D(sampLightmap, input.LightmapUV).rgb;
//	lightMapColor = (lightMapColor + RGB_to_Luminicance(lightMapColor)) / 2;
//	lightMapColor = RGB_to_xyY(lightMapColor);
//	lightMapColor.z *= 0.9f;
//	lightMapColor = xyY_to_RGB(lightMapColor);
//	pColor =  float4(lightMapColor, 1.0f);
		
	float4	baseColor;// = float4(DiffuseLight(vSunDirection, vSunColor, input.Normal), 1.0f);
	baseColor = tex2D(sampDiffuse, input.TextureUV);
	baseColor.rgb= lightMapColor;
	pColor = baseColor;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_3_0 ps_main();
		ZWriteEnable     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}
