#include	"lib/common.fxh"
#include	"lib/diffuse.fxh"
#include	"lib/lighting.fxh"

row_major	float3x4 	Bones[70] : BONESMATRICES;

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	Position 	: POSITION;
	float3	Normal 		: NORMAL;
	float2	TextureUV 	: TEXCOORD0;	
	float4  BlendWeights    : BLENDWEIGHT;
	float4  BlendIndices    : BLENDINDICES;
};

struct	VS_OUTPUT
{
	float4	Position : POSITION0;
	float2	TextureUV: TEXCOORD0;
	float3	Normal	 : TEXCOORD2;
};

//--------------------------------------------------------------------------------------
float3x4	SkinMatrix(in float4 BlendWeights, in float4 BlendIndices)
{
//	float3x4 skin = Bones[BlendIndices[0]];
	float3x4	skin = {float3(0.0f.xxx), float3(0.0f.xxx), float3(0.0f.xxx), float3(0.0f.xxx)};
	for(int i = 0; i < 4; ++i)
		skin += Bones[BlendIndices[i]] * BlendWeights[i];
	return	skin;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	float3x4 mSkin = SkinMatrix(input.BlendWeights, input.BlendIndices);
	
	float4	sPos = float4(mul(mSkin, input.Position), 1.0);
	float3	sNorm= mul(mSkin, input.Normal);
	output.Position = mul(WorldViewProjection(), sPos);
	output.Normal   = mul(WorldIT, sNorm);
	output.TextureUV= input.TextureUV;
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in VS_OUTPUT input, out float4 pColor : COLOR)
{
	float4	baseColor = float4(DiffuseLight(vSunDirection, vSunColor, input.Normal) +
							   AmbientLight(vSunColor), 1.0f);
	baseColor *= tex2D(sampDiffuse, input.TextureUV);
	pColor = baseColor;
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
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		FillMode 		 = Solid;
		CullMode		 = CW;
	}
}
