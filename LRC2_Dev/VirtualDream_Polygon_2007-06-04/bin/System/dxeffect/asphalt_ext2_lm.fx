#include "common.fxh"
#include "common_HDR_LM.fxh"
//#include "asphalt_common.fxh"

//------------------------------------
float glossiness
<
    string UIName = "Glossiness";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 2.0f;

float specLevel_asphalt
<
    string UIName = "Specular level (asphalt)";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;

float specLevel_water
<
    string UIName = "Specular level (water)";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 1.0f;


float specPower_asphalt
<
    string UIName = "Specular power (asphalt)";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 1024.0f;
> = 32.0f;

float specPower_water
<
    string UIName = "Specular power (water)";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 1024.0f;
> = 128.0f;

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.4f;


float overbrigth
<
    string UIName =  "Overbrigth";
    string UIWidget = "slider";
    half UIMin = 1.0;
    half UIMax = 4.0;
    half UIStep = 0.1;
> = 1.0f;

float bumpScale
<
    string UIName = "Bump Scale";
	string UIWidget = "Slider";
	float UIMin = -5.0f;
	float UIStep = 0.1f;
	float UIMax = 5.0f;
> = 1.0f;

float RoadDirtScale : RoadDirtScale = 1.0f;
float LightenCoef = 1.0f;

//------------------------------------

texture BaseTexture : TEX0
<
	string ResourceName = "asphalt_base.tga";
	string ResourceType = "2D";
>;

shared texture ReflectTexture : ENVMAP
<
	string ResourceName = "default_reflection.dds";
	string ResourceType = "CUBE";
>;

texture NormalTexture : TEX3
<
	string ResourceName = "asphalt_normal.tga";
	string ResourceType = "2D";
>;

texture SpecularTexture : RoadDirt
<
	string ResourceName = "asphalt_base.tga";
	string ResourceType = "2D";
	
>;


sampler2D BaseSampler = sampler_state
{
	Texture = <BaseTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

samplerCUBE ReflectSampler = sampler_state
{
	Texture = <ReflectTexture>;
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

sampler2D SpecularSampler = sampler_state
{
	Texture = <SpecularTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

float GetShininess()
{
	return specPower_water;
}

float4 PS_Mix(float3 diffColor, float3 reflectColor, float mix, float3 specColor, float gloss)
{
	float4 finalColor;
	finalColor.rgb = lerp(diffColor, reflectColor, mix) + specColor * gloss;
	finalColor.a = 1.0f;
	return finalColor;
}

//------------------------------------
struct vertexInputDefault2 {
    float3 Position	: POSITION;
    float3 Normal	: NORMAL;
    float2 UV0		: TEXCOORD0;
    float2 UV1		: TEXCOORD1;
};

struct vertexOutput_FFP_P0 {
	float4 hpos : POSITION;
	float4 diffColor : COLOR0;
	float2 uvBase : TEXCOORD0;
};

vertexOutput_FFP_P0 VS_FFP_P0(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	
	float4 diffColor;
	diffColor.rgb = GetDiffuse(Nn, Ln);
	diffColor.a = 1.0;

    vertexOutput_FFP_P0 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.uvBase = IN.UV0;
	return OUT;
}

struct vertexOutput_FFP_P1 {
	float4 hpos : POSITION;
	float4 diffColor : COLOR0;
	float3 reflectVec : TEXCOORD0;
	float2 uvGloss : TEXCOORD1;
};

vertexOutput_FFP_P1 VS_FFP_P1(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Rn = reflect(-Vn, Nn);
	float fresnel = GetFresnel(reflectivity, Nn, Vn);
	
	float4 diffColor;
	diffColor.rgb = 1.0f;
	diffColor.a = fresnel * glossiness;

    vertexOutput_FFP_P1 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.uvGloss = IN.UV0;
	OUT.reflectVec = Rn;
	return OUT;
}

struct vertexOutput_FFP_P2 {
	float4 hpos : POSITION;
	float4 diffColor : COLOR0;
	float2 uvGloss : TEXCOORD0;
};

vertexOutput_FFP_P2 VS_FFP_P2(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	
	float4 diffColor;
	diffColor.rgb = overbrigth * glossiness * GetSpecular(Nn, Vn, Ln, GetShininess());
	diffColor.a = 0.0f;

    vertexOutput_FFP_P2 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.uvGloss = IN.UV0;
	return OUT;
}

technique asphalt_ext_ffp
{
    pass p0
    {		
		VertexShader = compile vs_1_1 VS_FFP_P0();

        TextureFactor = 0xffffffff;

		Texture[0] = <BaseTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

        ColorOp[0]   = Modulate;
        ColorArg1[0] = Diffuse;
        ColorArg2[0] = Texture;
        AlphaOp[0] = SelectArg1;
        AlphaArg1[0] = TFactor;

        ColorOp[1]   = Disable;
        AlphaOp[1]   = Disable;
	}

    pass p1
    {		
		VertexShader = compile vs_1_1 VS_FFP_P1();

		ZFunc = equal;

  		AlphaBlendEnable = true;
  		BlendOp = Add;
  		SrcBlend = One;
  		DestBlend = InvSrcAlpha;

		Texture[0] = <ReflectTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

		Texture[1] = <BaseTexture>;
  		MinFilter[1] = Linear;
  		MagFilter[1] = Linear;
  		MipFilter[1] = Linear;

        ColorOp[0]   = Modulate;
        ColorArg1[0] = Diffuse | AlphaReplicate;
        ColorArg2[0] = Texture;
        AlphaOp[0]   = SelectArg1;
        AlphaArg1[0] = Diffuse;
        
        ColorOp[1]   = Modulate;
        ColorArg1[1] = Current;
        ColorArg1[1] = Texture | AlphaReplicate;
        
        AlphaOp[1]   = Modulate;
        AlphaArg1[1] = Current;
        AlphaArg2[1] = Texture;
  		
	}

    pass p2
    {		
		VertexShader = compile vs_1_1 VS_FFP_P2();

		ZFunc = equal;

  		AlphaBlendEnable = true;
  		BlendOp = Add;
  		SrcBlend = One;
  		DestBlend = One;

		Texture[0] = <BaseTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

        ColorOp[0]   = Modulate;
        ColorArg1[0] = Texture | AlphaReplicate;
        ColorArg2[0] = Diffuse;
        AlphaOp[0]   = SelectArg1;
        AlphaArg1[0] = Diffuse;
        
        ColorOp[1]   = Disable;
        AlphaOp[1]   = Disable;
	}

}

//------------------------------------

struct vertexOutput_PS1 {
	float4 hpos : POSITION;
	float4 diffColor : COLOR0;
	float4 specColor : COLOR1;
	float2 uvBase : TEXCOORD0;
	float3 reflectVec : TEXCOORD1;
};

vertexOutput_PS1 VS_PS1(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Rn = reflect(-Vn, Nn);

	float fresnel = GetFresnel(reflectivity, Nn, Vn);

	float4 diffColor, specColor;
	diffColor.rgb = GetDiffuse(Nn, Ln);
	diffColor.a = glossiness * fresnel;
	specColor.rgb = GetSpecular(Nn, Vn, Ln, GetShininess());
	specColor.a = 1.0;
	

    vertexOutput_PS1 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.specColor = specColor;
	OUT.uvBase = IN.UV0;
	OUT.reflectVec = Rn;
	return OUT;
}

float4 PS_PS1(vertexOutput_PS1 IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float4 baseColor = tex2D(diffMap, IN.uvBase);
	float3 reflectColor = texCUBE(reflectMap, IN.reflectVec);

	float4 diffColor = IN.diffColor * baseColor;
	float gloss = baseColor.a * glossiness;

	return PS_Mix(diffColor.rgb, reflectColor, diffColor.a, IN.specColor.rgb, gloss);
}

technique asphalt_ext_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_PS1();
		PixelShader = compile ps_1_1 PS_PS1(BaseSampler, ReflectSampler);
	}
}

//------------------------------------

struct vertexInputTangent2 {
    float3 Position	: POSITION;
    float2 UV0		: TEXCOORD0;
    float2 UV1		: TEXCOORD1;
    float3 Tangent  : TANGENT;
    float3 Binormal : BINORMAL;
    float3 Normal	: NORMAL;
};

struct vertexOutput_PS2 {
	float4 hpos : POSITION;
	float4 UV0 : TEXCOORD0;
	float4 UV1 : TEXCOORD1;
	float4 tangentRowX : TEXCOORD2;
	float4 tangentRowY : TEXCOORD3;
	float4 tangentRowZ : TEXCOORD4;
	float3 normVec : TEXCOORD5;
	float3 viewVec : TEXCOORD6;
	float3 lightVec : TEXCOORD7;
};

vertexOutput_PS2 VS_PS2(vertexInputTangent2 IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, V, Ln;
	VS_GetWorldNVunL(Position, IN.Normal, Nn, V, Ln);
	float3 Tn, Bn;
	VS_GetWorldTB(IN.Tangent, IN.Binormal, Tn, Bn);
	
	float4x3 tangentMtx = float4x3(Tn, Bn, Nn, V);
	float3x4 tangentMtxT = transpose(tangentMtx);
	
	vertexOutput_PS2 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);

	OUT.UV0.xy = IN.UV0;

	float4 wPos = mul (Position, WORLD); // TODO - we need just 2 components
	OUT.UV0.zw = wPos.xz * RoadDirtScale; //*0.002;

	OUT.UV1.xy = IN.UV1;
	OUT.UV1.zw = IN.UV1; //?

	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];
	OUT.normVec = Nn;
	OUT.viewVec = V;
	OUT.lightVec = Ln;

//	OUT.DirtUV.xy = IN.UV1;
	return OUT;
}

float3 modifyLighten (float3 inColor, float LightenVal)
{
	return inColor + (LightenVal - float3(0.5f, 0.5f, 0.5f));// * LightenCoef;
}

float3 modifyLighten3 (float3 inColor, float3 LightenCoef)
{
	float3 LC = (LightenCoef - float3(0.5f, 0.5f, 0.5f)) * 2;
	LC += inColor;
	return LC;
//float3 (clamp (inColor.r + LC, 0, 1),
//		       clamp (inColor.g + LC, 0, 1)
//		       clamp (inColor.b + LC, 0, 1))
}

float4 PS_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform samplerCUBE reflectMap, 
	uniform sampler2D normalMap,
	uniform sampler2D specularMap) : COLOR
{
	float2 uvBase = IN.UV0.xy;
	float2 uvDirt = IN.UV0.zw;
	float2 uvLightmap = IN.UV1.xy;

	float4 baseColor = tex2D(baseMap, uvBase);
	float4 c = tex2D(specularMap, uvDirt);
	float gloss = min (glossiness * c.w, 1.0f);
	baseColor.rgb = modifyLighten (baseColor, c.rgb);

	float3 norm = tex2D(normalMap, uvBase);
	norm -= 0.5f;
	//norm *= 3.0f;
	//norm.xy *= bumpScale;

	
	float3 bumpNn;
	bumpNn.x = dot(IN.tangentRowX.xyz, norm);
	bumpNn.y = dot(IN.tangentRowY.xyz, norm);
	bumpNn.z = dot(IN.tangentRowZ.xyz, norm);
//	bumpNn = normalize(bumpNn);

	//float3 Nn = normalize(float3(IN.tangentRowX.z, IN.tangentRowY.z, IN.tangentRowZ.z));
	//float3 Vn = normalize(float3(IN.tangentRowX.w, IN.tangentRowY.w, IN.tangentRowZ.w));
//	float3 Nn = normalize(IN.normVec);
	float3 Vn = normalize(IN.viewVec);
	float3 Nn = IN.normVec;
//	float3 Vn = IN.viewVec;

	float3 mixedNn = normalize(lerp(bumpNn, Nn, gloss));
//	float3 mixedNn = lerp(bumpNn, Nn, gloss);

	//reflect
	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(reflectMap, Rn).xyz;
	float fresnel = GetFresnel(reflectivity, Nn, Vn);

	//lighting
	float3 Ln = IN.lightVec;
	
	//lmap
//	float3 lmapColor = tex2D(LMapRGBSampler, IN.texCoordLMap).rgb * hdrGetLum(tex2D(LMapL16Sampler, IN.texCoordLMap).r);
	float3 lmapColor = tex2D(LMapRGBSampler, uvLightmap).rgb * hdrGetLum(tex2D(LMapL16Sampler, uvLightmap).r);
//	resColor.rgb = baseColor.rgb * lmapColor * IN.diffColor;

	float3 diffColor = GetDiffuse(mixedNn, Ln);// * hdrScale;
//	float3 diffColor;// = GetDiffuse(Nn, Ln);// * hdrScale;
	diffColor*=lmapColor;

	
	//specular
//	float specLevel = lerp(specLevel_asphalt + (c.r -0.5)* 2, specLevel_water, gloss);
	float specLevel = lerp(specLevel_asphalt, specLevel_water, gloss);
	float specPower = lerp(specPower_asphalt, specPower_water, gloss);
	
	float3 specColor = GetSpecular(mixedNn, Vn, Ln, specPower);
//	specColor *= overbrigth;

	//final
	
//	return PS_Mix(diffColor * baseColor.rgb, reflectColor, gloss * fresnel, specColor, specLevel) * hdrScale;
//	return float4 (specColor.x, specColor.y, specColor.z, 1) * hdrScale;
//	return float4 (diffColor.x, diffColor.y, diffColor.z, 1) * hdrScale;
	return PS_Mix(diffColor * baseColor.rgb, reflectColor, gloss * fresnel, specColor, specLevel) * hdrScale;
	
}

technique asphalt_ext_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2(BaseSampler, ReflectSampler, NormalSampler, SpecularSampler);
	}
}
