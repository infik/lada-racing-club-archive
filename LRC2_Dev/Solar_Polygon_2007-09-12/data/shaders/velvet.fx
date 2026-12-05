#include "lib/common.fxh"
#include "lib/lighting.fxh"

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
> = 5.0;


float RollOff <
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1.0;
    float UIStep = 0.05;
	string UIName = "Edge Rolloff";
> = 0.3;

//------------------------------------


texture NormalMap
<
	string ResourceName = "default_bump_normal.dds";
	string ResourceType = "2D";
>;

sampler2D NormalSampler = sampler_state
{
	Texture = <NormalMap>;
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
    diffColor = AmbientLight(vSunColor) + vSunColor * diffContrib;
    specColor = vdn * FuzzColor * vSunColor;
}

void VS_GetTangentVL(float4 objPos, float3 objNorm, float3 objTangent, float3 objBinormal, out float3 Vn, out float3 Ln)
{
	float3x3 WorldViewIT = WorldViewIT();

	float3 viewVertPos = mul(WorldView(), objPos).xyz;
	float3 viewLightDir = mul(View, vSunDirection.xyz);
	
	float3 viewTangent = mul(WorldViewIT, objTangent);
	float3 viewBinormal = mul(WorldViewIT, objBinormal);
	float3 viewNormal = mul(WorldViewIT, objNorm);

	float3x3 TangentMtx;
	TangentMtx[0] = normalize(viewTangent);
	TangentMtx[1] = normalize(viewBinormal);
	TangentMtx[2] = normalize(viewNormal);
	//float3x3 TangentMtx = float3x3(viewTangent, viewBinormal, viewNormal);

	Vn = normalize( mul(TangentMtx, -viewVertPos) );
	Ln = normalize( mul(TangentMtx, -viewLightDir) );
}

float3 VS_GetViewNVL(float4 objPos, float3 objNorm, out float3 Nn, out float3 Vn, out float3 Ln)
{
	float3x3 WorldViewIT = WorldViewIT();

	float3 viewVertPos = mul(WorldView(), objPos).xyz;
	float3 viewNormal = mul(WorldViewIT, objNorm);
	float3 viewLightDir = mul(View, vSunDirection.xyz);
	
	Nn = normalize(viewNormal);
	Vn = normalize(-viewVertPos);
	Ln = normalize(-viewLightDir);
	
	return viewVertPos;
}

float4 PS_MixDiffSpec(float4 baseColor, float3 diffColor, float3 specColor) : COLOR
{
	float4 finalColor;
	finalColor.rgb = diffColor * baseColor.rgb + specColor;
	finalColor.a = baseColor.a;
	return finalColor;
}

struct vertexOutput_FFP_PS1_DiffSpec {
    float4 hpos : POSITION;
    float2 uvBase : TEXCOORD0;
    float3 diffColor : COLOR0;
    float3 specColor : COLOR1;
};


//-----------------------------------
vertexOutput_FFP_PS1_DiffSpec VS_FFP_PS1(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetViewNVL(Position, IN.Normal, Nn, Vn, Ln);

	float3 diffColor, specColor;
	Lit_Velvet(Nn, Vn, Ln, diffColor, specColor);

	vertexOutput_FFP_PS1_DiffSpec OUT;
	OUT.hpos = mul(WorldViewProjection(), Position);
	OUT.uvBase = IN.UV0;
	OUT.diffColor = diffColor;
	OUT.specColor = specColor;
	return OUT;
}

float4 PS_PS1_DiffSpec(vertexOutput_FFP_PS1_DiffSpec IN, uniform sampler2D baseMap) : COLOR
{
	float4 baseColor = tex2D(baseMap, IN.uvBase);
	return PS_MixDiffSpec(baseColor, IN.diffColor, IN.specColor);
}

technique velvet_ps1
{
    pass p0 
    {		
		CullMode = CW;
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1_DiffSpec(sampDiffuse);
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
	OUT.hpos = mul(WorldViewProjection(), Position);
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
/*
technique velvet_ps2
{
    pass p0 
    {	
		CullMode = CW;
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2(sampDiffuse, NormalSampler);
    }
}
*/
