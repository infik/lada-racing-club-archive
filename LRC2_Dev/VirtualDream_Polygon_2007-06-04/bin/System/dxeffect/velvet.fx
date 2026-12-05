#include "common.fxh"

//------------------------------------

float bumpScale
<
    string UIName = "Bump Scale";
	string UIWidget = "Slider";
	float UIMin = -5.0f;
	float UIStep = 0.1f;
	float UIMax = 5.0f;
> = 1.0f;

float3 PrimaryColor : DIFFUSE <
	string UIWidget = "Color";
	string UIName = "Primary Color";
> = {0.5f, 0.5f, 0.5f};

float3 UnderColor <
	string UIWidget = "Color";
	string UIName = "Under Color";
> = {0.2f, 0.2f, 1.0f};

float3 FuzzColor <
	string UIWidget = "Color";
	string UIName = "Fuzz Color";
> = {0.7f, 0.7f, 0.75f};

float FuzzPower <
    string UIWidget = "slider";
    float UIMin = 1.0;
    float UIMax = 5.0;
    float UIStep = 0.05;
	string UIName = "Fuzz Power";
> = 1.0;


float RollOff <
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1.0;
    float UIStep = 0.05;
	string UIName = "Edge Rolloff";
> = 0.3;

//------------------------------------

texture DiffuseTexture : TEX0
<
	string ResourceName = "default_color.dds";
	string ResourceType = "2D";
>;

texture NormalTexture : TEX1
<
	string ResourceName = "default_bump_normal.dds";
	string ResourceType = "2D";
>;

sampler2D DiffuseSampler = sampler_state
{
	Texture = <DiffuseTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D NormalSampler = sampler_state
{
	Texture = <NormalTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

void Lit_Velvet(float3 Nn, float3 Vn, float3 Ln, out float3 diffColor, out float3 specColor)
{
    float3 Hn = normalize(Vn + Ln);
    
    float ldn = max(dot(Ln, Nn), 0.0f);
    float subLamb = max(smoothstep(-RollOff, 1.0f, ldn) - smoothstep(0.0f, 1.0f, ldn), 0.0f);
    float vdn = pow(1.0f - max(dot(Vn, Nn), 0.0f), FuzzPower);
    
    float3 diffContrib = ldn * PrimaryColor + subLamb * UnderColor;
    diffColor = VMAINLIGHTAMBIENT.rgb + diffContrib * VMAINLIGHTDIFFUSE.rgb;
    specColor = (vdn * FuzzColor) * VMAINLIGHTDIFFUSE.rgb;
}

//-----------------------------------

vertexOutput_FFP_PS1_DiffSpec VS_FFP_PS1(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetViewNVL(Position, IN.Normal, Nn, Vn, Ln);

	float3 diffColor, specColor;
	Lit_Velvet(Nn, Vn, Ln, diffColor, specColor);

	vertexOutput_FFP_PS1_DiffSpec OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.uvBase = IN.UV0;
	OUT.diffColor = diffColor;
	OUT.specColor = specColor;
	return OUT;
}

technique velvet_ffp
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		
		Texture[0] = <DiffuseTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

        ColorOp[0]   = Modulate;
        ColorArg1[0] = Texture;
        ColorArg2[0] = Diffuse;
        AlphaOp[0]   = SelectArg1;
        AlphaArg1[0] = Texture;
        
        ColorOp[1]   = Add;
        ColorArg1[1] = Current;
        ColorArg2[1] = Specular;
        AlphaOp[1]   = Disable;
    }
}

technique velvet_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1_DiffSpec(DiffuseSampler);
    }
}

//-----------------------------------

struct vertexOutput_PS2 {
    float4 hpos : POSITION;
    float2 texCoord : TEXCOORD0;
	float3 eyeVec : TEXCOORD1;
	float3 lightVec : TEXCOORD2;
};

vertexOutput_PS2 VS_PS2(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Vn, Ln;
	VS_GetTangentVL(Position, IN.Normal, IN.Tangent, IN.Binormal, Vn, Ln);

    vertexOutput_PS2 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord = IN.UV0;
	OUT.eyeVec = Vn;
	OUT.lightVec = Ln;
	return OUT;
}

float4 PS_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform sampler2D normMap) : COLOR
{
	float2 uvBase = IN.texCoord;
	float2 uvNorm = IN.texCoord;

	float3 norm = tex2D(normMap, uvNorm).xyz;
	norm -= 0.5f; norm.xy *= bumpScale;

	float3 Nn = normalize(norm);
    float3 Vn = normalize(IN.eyeVec);
	float3 Ln = normalize(IN.lightVec);

	float3 diffColor, specColor;
	Lit_Velvet(Nn, Vn, Ln, diffColor, specColor);

	float4 baseColor = tex2D(baseMap, uvBase);
	return PS_MixDiffSpec(baseColor, diffColor, specColor);
}

technique velvet_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2(DiffuseSampler, NormalSampler);
    }
}
