//------------------------------------

float4x4 WORLDVIEWPROJECTION : WorldViewProjection < string UIWidget = "None"; >;
float4x4 WORLDVIEW : WorldView < string UIWidget = "None"; >;
float4x4 WORLDINVERSE : WorldInverse < string UIWidget = "None"; >;
float4x4 VIEW : View < string UIWidget = "None"; >;

//------------------------------------

float4 VMAINLIGHTDIR : Direction
<
	string UIName = "Main Light Direction";
	string Object = "DirectionalLight";
    string Space = "World";
> = {1.0f, 1.0f, 1.0f, 0.0f};

float4 VMAINLIGHTAMBIENT : Ambient
<
    string UIName = "Main Light Ambient";
    string Object = "DirectionalLight";
> = {0.2f, 0.2f, 0.2f, 1.0f};

float4 VMAINLIGHTDIFFUSE : Diffuse
<
    string UIName = "Main Light Diffuse";
    string Object = "DirectionalLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

//------------------------------------

float shininess
<
    string UIName = "Specular Power";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 128.0f;

float glossiness
<
    string UIName = "Specular Coeff";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.1f;
	float UIMax = 1.0f;
> = 1.0f;

float bumpScale
<
    string UIName = "Bump Scale";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 5.0f;
> = 1.0f;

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

#define ANISO_TEX_SIZE 256

texture AnisoTexture : TEX2
<
	string ResourceName = "aniso.dds";
	string ResourceType = "2D";
    //string function = "aniso_vals";
    //string UIWidget = "None";
    //float2 Dimensions = { ANISO_TEX_SIZE, ANISO_TEX_SIZE };
>;

float4 aniso_vals(float2 pos : POSITION, float ps : PSIZE) : COLOR
{
	pos *= 5.0f; pos %= 1.0f;
	float2 p = normalize(pos - 0.5f);

	float3 dir = float3(p.y, -p.x, 0.0f);
    return float4((dir + 1.0f) * 0.5f, 1.0f);
}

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

sampler2D AnisoSampler = sampler_state
{
	Texture = <AnisoTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct vertexInput {
    float3 Position	: POSITION;
    float3 Normal	: NORMAL;
    //float4 Color0	: COLOR0;
    float2 UV0		: TEXCOORD0;
    float3 Tangent  : TANGENT;
    float3 Binormal : BINORMAL;
};

void Lit_Aniso(float dnl, float3 Tn, float3 Vn, float3 Ln, out float4 diffColor, out float4 specColor)
{
	float3 aNn = normalize(Ln - Tn * dot(Ln, Tn));
    float3 Hn = normalize(Vn + Ln);

	float vis = (dnl > 0.0f);
	float diff = vis * dnl * max(dot(Ln, aNn), 0.0f);
	float spec = vis * pow(max(dot(Hn, aNn), 0.0f), shininess) * glossiness;

    diffColor = VMAINLIGHTAMBIENT + VMAINLIGHTDIFFUSE * diff;
    specColor = VMAINLIGHTDIFFUSE * spec;
}

//------------------------------------

struct vertexOutput {
    float4 hpos : POSITION;
    float4 diffColor : COLOR0;
    float4 specColor : COLOR1;
    float2 texCoord0 : TEXCOORD0;
};

vertexOutput VS_FFP_PS1(vertexInput IN)
{
	float4x4 WorldViewIT = WORLDVIEW; //FIXIT!!!

	vertexOutput OUT;

	float4 pos = float4(IN.Position.xyz, 1.0);
	float3 viewVertPos = mul(pos, WORLDVIEW).xyz;
	float3 viewLightDir = mul(VMAINLIGHTDIR.xyz, VIEW);
	float3 viewNormal = mul(IN.Normal.xyz, WorldViewIT);
	float3 viewTangent = mul(IN.Tangent.xyz, WorldViewIT);

	float3 Nn = normalize(viewNormal);
	float3 Vn = normalize(-viewVertPos);
	float3 Ln = normalize(-viewLightDir);
	float3 Tn = normalize(viewTangent);

	Lit_Aniso(dot(Ln, Nn), Tn, Vn, Ln, OUT.diffColor, OUT.specColor);

	OUT.hpos = mul(pos, WORLDVIEWPROJECTION);
	OUT.texCoord0 = IN.UV0;
	return OUT;
}

float4 PS_PS1(vertexOutput IN, uniform sampler2D texmap) : COLOR
{
	float4 texColor = tex2D(texmap, IN.texCoord0);
	return IN.diffColor * texColor + IN.specColor;
}

technique anisotrop_ffp
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();

		Texture[0] = <DiffuseTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

        ColorOp[0]   = Modulate;
        ColorArg1[0] = Diffuse;
        ColorArg2[0] = Texture;
        AlphaOp[0]   = Modulate;
        AlphaArg1[0] = Diffuse;
        AlphaArg2[0] = Texture;
        
        ColorOp[1]   = Add;
        ColorArg1[1] = Current;
        ColorArg2[1] = Specular;
        AlphaOp[1]   = Add;
        AlphaArg1[1] = Current;
        AlphaArg2[1] = Specular;
    }
}

technique anisotrop_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1(DiffuseSampler);
	}
}

//------------------------------------

struct vertexOutput_PS2 {
	float4 hpos : POSITION;
	float3 eyeVec : TEXCOORD0;
	float3 lightVec : TEXCOORD1;
	float2 texCoord : TEXCOORD2;
};

vertexOutput_PS2 VS_PS2(vertexInput IN)
{
    float4x4 WorldViewIT = WORLDVIEW; //FIXIT!!!
    vertexOutput_PS2 OUT;

	float4 pos = float4(IN.Position.xyz, 1.0);
	float3 viewVertPos = mul(pos, WORLDVIEW).xyz;
	float3 viewLightDir = mul(VMAINLIGHTDIR.xyz, VIEW);
	
	float3 viewTangent = mul(IN.Tangent.xyz, WorldViewIT);
	float3 viewBinormal = mul(IN.Binormal.xyz, WorldViewIT);
	float3 viewNormal = mul(IN.Normal.xyz, WorldViewIT);

	float3x3 TangentSpace = float3x3(viewTangent, viewBinormal, viewNormal);

	OUT.eyeVec = mul(TangentSpace, -viewVertPos);
	OUT.lightVec = mul(TangentSpace, -viewLightDir);

	OUT.hpos = mul(pos, WORLDVIEWPROJECTION);
	OUT.texCoord = IN.UV0;

	return OUT;
}

float4 PS_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D diffMap, 
	uniform sampler2D normalMap, 
	uniform sampler2D anisoMap) : COLOR
{
	float3 Vn = normalize(IN.eyeVec);
	float3 Ln = normalize(IN.lightVec);

	float3 norm = tex2D(normalMap, IN.texCoord).xyz;
	norm -= 0.5f; norm.xy *= bumpScale;

	float3 Nn = normalize(norm);

	float3 Tn = tex2D(anisoMap, IN.texCoord).xyz;
	Tn = normalize(Tn - dot(Nn, Tn) * Nn);

	float4 diffColor;
	float4 specColor;
	
	Lit_Aniso(Ln.z, Tn, Vn, Ln, diffColor, specColor);

	float4 texColor = tex2D(diffMap, IN.texCoord);
	return diffColor * texColor + specColor;
}
technique anisotrop_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2(DiffuseSampler, NormalSampler, AnisoSampler);
	}
}
