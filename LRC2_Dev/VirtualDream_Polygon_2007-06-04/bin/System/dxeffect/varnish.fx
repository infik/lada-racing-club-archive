#include "common.fxh"
#include "common_HDR.fxh"

//------------------------------------
float glossiness
<
    string UIName = "Glossiness";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 1.0f;

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;


float3 diff1Color
<
    string UIName = "Diffuse1 Color";
	string UIWidget = "Color";
> = {1.0f, 1.0f, 1.0f};

float3 diff2Color
<
    string UIName = "Diffuse2 Color";
	string UIWidget = "Color";
> = {1.0f, 1.0f, 1.0f};

float gradient = 0.0f;

float shininess
<
    string UIName = "Specular Power";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 16.0f;

float overbrigth
<
    string UIName =  "Overbrigth";
    string UIWidget = "slider";
    half UIMin = 1.0;
    half UIMax = 4.0;
    half UIStep = 0.1;
> = 1.0f;

float noisetile
<
    string UIName = "Noise Tile";
	string UIWidget = "Slider";
	float UIMin = 1.0f;
	float UIStep = 1;
	float UIMax = 32.0f;
> = 16.0f;

//------------------------------------

texture DiffuseTexture : TEX0
<
	string ResourceName = "default_color.dds";
	string ResourceType = "2D";
>;

shared texture ReflectTexture : ENVMAP
<
	string ResourceName = "default_reflection.dds";
	string ResourceType = "CUBE";
>;

sampler2D DiffuseSampler = sampler_state
{
	Texture = <DiffuseTexture>;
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

float3 LitDiff(float3 Nn, float3 Vn, float3 Ln)
{
	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float l_dot_n = max(dot(Ln, Nn), 0.0f);

	float3 mixedColor = lerp(diff2Color, diff1Color, v_dot_n);
	
	float3 diffColor = mixedColor * (VMAINLIGHTAMBIENT.rgb + VMAINLIGHTDIFFUSE.rgb * l_dot_n);
	return diffColor;
}

float3 LitSpec(float3 Nn, float3 Vn, float3 Ln)
{
    float3 Hn = normalize(Vn + Ln);
   
    float spec = pow(max(dot(Hn, Nn), 0.0f), shininess);
    
    float3 specColor = glossiness * spec * VMAINLIGHTDIFFUSE.rgb * 10;
    return specColor;
}

float Lit(float3 Nn, float3 Nf, float3 Vn, float3 Ln, float4 vertColor, out float3 diffColor, out float3 specColor)
{
    float3 Hn = normalize(Vn + Ln);

    float4 litV = lit(dot(Ln, Nn), dot(Hn, Nf), shininess);
	float diff = litV.y;
	float spec = litV.z * glossiness * overbrigth;

	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float fresnel = GetFresnel(reflectivity, v_dot_n);

	float3 mixedColor;
	if (gradient > 0.0f)
		mixedColor = vertColor.rgb;
	else
		mixedColor = lerp(diff2Color, diff1Color, v_dot_n);

    diffColor = (1.0f - fresnel) * mixedColor * (VMAINLIGHTAMBIENT.rgb + VMAINLIGHTDIFFUSE.rgb * diff);
    specColor = (VMAINLIGHTDIFFUSE.rgb * spec);
    
    return (fresnel * glossiness);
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

	float4 diffColor, specColor;
	diffColor.a = Lit(Nn, Nn, Vn, Ln, IN.Color, diffColor.rgb, specColor.rgb);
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
	
	float4 finalColor;
	finalColor.rgb = IN.diffColor.rgb * baseColor.rgb + IN.specColor.rgb + IN.diffColor.a * reflectColor;
	finalColor.a = baseColor.a;
	return finalColor;
}

//------------------------------------

struct vertexOutput_PS2 {
	float4 hpos : POSITION;
	float4 texCoord : TEXCOORD0;
	float4 tangentRowX : TEXCOORD1;
	float4 tangentRowY : TEXCOORD2;
	float4 tangentRowZ : TEXCOORD3;
	float3 lightVec : TEXCOORD4;
	float4 Color: COLOR0;
};

vertexOutput_PS2 VS_PS2(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Tn, Bn;
	VS_GetWorldTB(IN.Tangent, IN.Binormal, Tn, Bn);
	
	float4x3 tangentMtx = float4x3(Tn, Bn, Nn, Vn);
	float3x4 tangentMtxT = transpose(tangentMtx);
	
    vertexOutput_PS2 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord.xy = IN.UV0; OUT.texCoord.zw = IN.UV0 * noisetile;
	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];
	OUT.lightVec = Ln;
	OUT.Color = IN.Color;
	return OUT;
}


float4 PS_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float2 uvBase = IN.texCoord.xy;

	float3 Nn = normalize(float3(IN.tangentRowX.z, IN.tangentRowY.z, IN.tangentRowZ.z));
	float3 Vn = normalize(float3(IN.tangentRowX.w, IN.tangentRowY.w, IN.tangentRowZ.w));
	float3 Ln = /*normalize*/(IN.lightVec);

	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float fresnel = GetFresnel(reflectivity, v_dot_n);
	
	//diffuse
	float l_dot_n = dot(Ln, Nn);
	float self_shadow = (l_dot_n > 0.0f);
	l_dot_n = max(l_dot_n, 0.0f);
	
	float3 mixedColor;
	if (gradient > 0.0f)
		mixedColor = IN.Color.rgb;
	else
		mixedColor = lerp(diff2Color, diff1Color, v_dot_n);
    float3 diffColor = mixedColor * (VMAINLIGHTAMBIENT.rgb + VMAINLIGHTDIFFUSE.rgb * l_dot_n);

	//reflect
	float3 VRn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(reflectMap, VRn).xyz;
	reflectColor *= glossiness;

	//specular
	float3 specColor = VMAINLIGHTDIFFUSE.rgb * (overbrigth * self_shadow * glossiness) * hdrScale;
	
	float3 Rn = reflect(-Ln, Nn);
	float r_dot_n = max(dot(Rn, Nn), 0.0f);
	float3 specCoatColor = specColor * pow(r_dot_n, shininess);
	
	//final
	float4 baseColor = tex2D(diffMap, uvBase);
	diffColor *= baseColor.rgb;
	
	float4 finalColor;
	
	finalColor.rgb = (lerp(diffColor, reflectColor, fresnel) + specCoatColor) * hdrScale;// * 2.0f;
	finalColor.a = baseColor.a;
	return finalColor;
}

technique varnish_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_PS2(DiffuseSampler, ReflectSampler);
	}
}

technique varnish_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_PS1();
		PixelShader = compile ps_1_1 PS_PS1(DiffuseSampler, ReflectSampler);
	}
}