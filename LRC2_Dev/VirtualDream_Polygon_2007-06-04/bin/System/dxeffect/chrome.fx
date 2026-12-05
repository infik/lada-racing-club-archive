#include "common.fxh"

//------------------------------------
float glossiness
<
    string UIName = "Glossiness";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 1.0f;

float chrome_reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.4f;

//------------------------------------

#include "common_envmap.fxh"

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

//------------------------------------

vertexOutput_FFP_PS1_Envmap VS_FFP_PS1(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Rn = reflect(-Vn, Nn);

	float fresnel = GetFresnel(chrome_reflectivity, Nn, Vn);
	
	float4 diffColor;
	diffColor.rgb = (1.0f - fresnel) * GetDiffuse(Nn, Ln);
	diffColor.a = fresnel * glossiness;

    vertexOutput_FFP_PS1_Envmap OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.texCoord = IN.UV0;
	OUT.reflectVec = Rn;
	return OUT;
}

//------------------------------------

float4 PS_PS2(vertexOutput_PS2_Envmap IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float3 Nn = normalize(IN.normVec);
	float3 Vn = normalize(IN.eyeVec);

	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(reflectMap, Rn).xyz;
	float3 specColor = reflectColor * glossiness * chrome_reflectivity;
	
	float3 Ln = normalize(IN.lightVec);
	
	float4 baseColor = tex2D(diffMap, IN.texCoord);
	
	float4 finalColor;
	finalColor.rgb = specColor;
	finalColor.a = baseColor.a;
	return finalColor;
}

technique chrome_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2_Envmap();
		PixelShader = compile ps_2_0 PS_PS2(DiffuseSampler, ReflectSampler);
	}
}

//------------------------------------

float4 PS_PS1(vertexOutput_FFP_PS1_Envmap IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float4 baseColor = tex2D(diffMap, IN.texCoord);
	float3 reflectColor = texCUBE(reflectMap, IN.reflectVec) * chrome_reflectivity;

	float4 finalColor;
	finalColor.rgb = reflectColor;
	finalColor.a = baseColor.a;
	return finalColor;
}

technique chrome_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1(DiffuseSampler, ReflectSampler);
	}
}