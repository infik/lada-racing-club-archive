#include "lib/common.fxh"
#include "lib/common_HDR.fxh"
#include "lib/lighting.fxh"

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
> = {1.0f, 0.8f, 0.0f};

float3 diff2Color
<
    string UIName = "Diffuse2 Color";
	string UIWidget = "Color";
> = {1.0f, 0.3f, 0.0f};



float shininess
<
    string UIName = "Specular Power";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 4.0f;

float3 flakeColor
<
    string UIName = "Flake Color";
	string UIWidget = "Color";
> = {1.0f, 1.0f, 0.5f};

float flake_shininess
<
    string UIName = "Flake Shininess";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 16.0f;

float flake_reflectivity
<
    string UIName = "Flake Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.02;
	float UIMax = 1.0f;
> = 1.0f;

float overbright
<
    string UIName =  "Overbright";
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
> = 8.0f;

//------------------------------------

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

//------------------------------------

texture ReflectionMap
<
    string UIName = "ReflectionMap";
	string ResourceName = "default_reflection.dds";
	string ResourceType = "CUBE";
>;

texture BumpNoiseMap
<
    string UIName = "BumpNoiseMap";
	string ResourceName = "bumpnoise512.tga";
	string ResourceType = "2D";
	
>;

samplerCUBE ReflectSampler = sampler_state
{
	Texture = <ReflectionMap>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D BumpNoiseSampler = sampler_state
{
	Texture = <BumpNoiseMap>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};


float3 VS_GetWorldNVunL(float4 objPos, float3 objNorm, out float3 Nn, out float3 V, out float3 Ln)
{
	float3 worldPos = mul(World, objPos).xyz;
	float3 worldNorm = mul(WorldIT, objNorm);

	Nn = normalize(worldNorm);
//	V = (ViewI[3].xyz - worldPos);
//	V = ViewI[0].xyz;
	V = float3 (ViewI[0].w, ViewI[1].w, ViewI[2].w) - worldPos;
	Ln = normalize(-vSunDirection.xyz);
	
	return worldPos;
}

float3 VS_GetWorldNVL(float4 objPos, float3 objNorm, out float3 Nn, out float3 Vn, out float3 Ln)
{
	float3 V;
	float3 worldPos = VS_GetWorldNVunL(objPos, objNorm, Nn, V, Ln);
	Vn = normalize(V);
	
	return worldPos;
}

void VS_GetWorldTB(float3 objTangent, float3 objBinormal, out float3 Tn, out float3 Bn)
{
    float3 worldTangent = normalize( mul(WorldIT, objTangent) );
    float3 worldBinormal = normalize( mul(WorldIT, objBinormal) );
    
	Tn = normalize(worldTangent);
	Bn = normalize(worldBinormal);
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
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(IN.Position, IN.Normal, Nn, Vn, Ln);
	float3 Tn, Bn;
	VS_GetWorldTB(IN.Tangent, IN.Binormal, Tn, Bn);
	
	float4x3 tangentMtx = float4x3(Tn, Bn, Nn, Vn);
	float3x4 tangentMtxT = transpose(tangentMtx);
	
    vertexOutput_PS2 OUT;
	OUT.hpos = mul(WorldViewProjection(), IN.Position);
	OUT.texCoord.xy = IN.UV0; 
	OUT.texCoord.zw = IN.UV0 * noisetile;
	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];
	OUT.lightVec = Ln;
	OUT.Color = IN.Color;
	return OUT;
}


float4 PS_PS2(vertexOutput_PS2 IN,
	uniform sampler2D diffMap
	,uniform samplerCUBE reflectMap,
	uniform sampler2D bumpNoiseMap
	) : COLOR
{
	float2 uvBase = IN.texCoord.xy;
	float2 uvNoise = IN.texCoord.zw;

	float3 normFlake = tex2D(bumpNoiseMap, uvNoise);
	normFlake = normFlake * 2.0 - float3(1.0f, 1.0f, 1.0f);
	
	float3x3	TBN = {IN.tangentRowX.xyz,
					IN.tangentRowY.xyz,
					IN.tangentRowZ.xyz};


//	float3 Nn = normalize(float3(IN.tangentRowX.z, IN.tangentRowY.z, IN.tangentRowZ.z));
//	float3 Vn = normalize(float3(IN.tangentRowX.w, IN.tangentRowY.w, IN.tangentRowZ.w));
	float3 Nn = float3(IN.tangentRowX.z, IN.tangentRowY.z, IN.tangentRowZ.z);
	float3 Vn = float3(IN.tangentRowX.w, IN.tangentRowY.w, IN.tangentRowZ.w);
	float3 Ln = IN.lightVec;

	float3 Nf = mul(TBN, normFlake);
//      	return float4(Nn, 1.0f);
	Nf = (Nf + Nn * flake_reflectivity) * 0.6f;

	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float fresnel = GetFresnel(reflectivity, v_dot_n);
	
	//diffuse
	float l_dot_n = dot(Ln, Nn);
	float self_shadow = (l_dot_n > 0.0f);
	l_dot_n = max(l_dot_n, 0.0f);
	
	float3 mixedColor;
	if (diff1Color.x < 0.0f)
		mixedColor = IN.Color.rgb;
	else
		mixedColor = lerp(diff2Color, diff1Color, v_dot_n);
	float3 diffColor = mixedColor * (AmbientLight(vSunColor) + vSunColor * l_dot_n);

	//reflect
	float3 VRn = reflect(-Vn, Nn);
	//float3 reflectColor = texCUBE(reflectMap, VRn).xyz;
	float3 reflectColor = hdrDecodeRGB_L16(texCUBE(sampEnvMapRGB, VRn), texCUBE(sampEnvMapL16, VRn).r).rgb;
	reflectColor *= glossiness;

	//specular
	float3 specColor = 0;//vSunColor * (overbright * self_shadow * glossiness);

	float3 Rn = reflect(-Ln, Nn);
	float3 fRn = reflect(-Ln, Nf);
	float r_dot_n = max(dot(Rn, Vn), 0.0f);
	float3 specCoatColor = specColor * pow(r_dot_n, shininess);
	float3 specFlakeColor = specColor * pow(max(dot(fRn, Vn), 0.0f), flake_shininess);
	specFlakeColor *= flakeColor;
	
	//final
	//float4 baseColor = tex2D(diffMap, uvBase);
	//diffColor *= baseColor.rgb;
    //return	float4(diffColor, 1.0f);
         

	float4 finalColor;
	finalColor.rgb = lerp(diffColor + specFlakeColor, reflectColor, fresnel);// + specCoatColor;
//	float3 dbgDir = float3 (IN.tangentRowX.z, IN.tangentRowY.z, IN.tangentRowZ.z);
//	float3 dbgDir = Nf;
//	finalColor.rgb = (dbgDir + float3(1,1,1)) * 0.5f;
//	finalColor.rgb = reflectColor;
//	finalColor.rgb = specFlakeColor;// + diffColor;// + specCoatColor;
	finalColor.a = 1;//baseColor.a;
//	finalColor = tex2D(diffMap, uvBase);
	return finalColor;
}

technique metal_flake_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_3_0 PS_PS2(sampDiffuse, ReflectSampler, BumpNoiseSampler);
		CULLMODE = CW;
	}
}
/*
technique metal_flake_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_PS1();
		PixelShader = compile ps_1_1 PS_PS1(DiffuseSampler, ReflectSampler);
	}
}
*/