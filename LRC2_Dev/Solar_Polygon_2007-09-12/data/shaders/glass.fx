#include "lib/common.fxh"

//------------------------------------
float glossiness
<
    string UIName = "Glossiness";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.95f;

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.25f;

float opacity
<
    string UIName = "Opacity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.75f;

//------------------------------------

#include "lib/common_envmap.fxh"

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
	SRGBTexture = 1.0f;
};

samplerCUBE ReflectSampler = sampler_state
{
	Texture = <ReflectTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
	SRGBTexture = 1.0f;
};

//------------------------------------

vertexOutput_FFP_PS1_Envmap VS_FFP_PS1(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Rn = reflect(-Vn, Nn);

	float fresnel = GetFresnel(reflectivity, Nn, Vn);
	
	float4 diffColor;
	diffColor.rgb = fresnel * glossiness;
	diffColor.a = (1.0f - opacity) * (1.0f - fresnel);

    vertexOutput_FFP_PS1_Envmap OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.diffColor = diffColor;
	OUT.texCoord = IN.UV0;
	OUT.reflectVec = Rn;
	return OUT;
}

float4 PS_PS1(vertexOutput_FFP_PS1_Envmap IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float4 baseColor = tex2D(diffMap, IN.texCoord);
	float3 reflectColor = texCUBE(reflectMap, IN.reflectVec);

	float4 finalColor;
	finalColor.rgb = IN.diffColor.rgb * reflectColor;
	finalColor.a = IN.diffColor.a;
	return finalColor;
}


technique envmap_alpha_ffp
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();

		CullMode = ccw;
		
		AlphaBlendEnable = true;
		BlendOp = Add;		
		SrcBlend = One;
		DestBlend = SrcAlpha;
		
		Texture[0] = <DiffuseTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

		Texture[1] = <ReflectTexture>;
  		MinFilter[1] = Linear;
  		MagFilter[1] = Linear;
  		MipFilter[1] = Linear;

        ColorOp[0]   = SelectArg1;
        ColorArg1[0] = Diffuse;
        ColorArg2[0] = Texture;

        ColorOp[1]   = Modulate;
        ColorArg1[1] = Current;
        ColorArg2[1] = Texture;

        AlphaOp[0] = SelectArg1;
        AlphaArg1[0] = Diffuse;
        AlphaArg2[0] = Texture;
        
        AlphaOp[1] = Disable;
	}
}


technique envmap_alpha_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1(DiffuseSampler, ReflectSampler);

		CullMode = ccw;
		
		AlphaBlendEnable = true;
		BlendOp = Add;		
		SrcBlend = One;
		DestBlend = SrcAlpha;
	}
}



//------------------------------------

float4 PS_PS2(vertexOutput_PS2_Envmap IN, 
	uniform sampler2D diffMap, 
	uniform samplerCUBE reflectMap) : COLOR
{
	float3 Nn = normalize(IN.normVec);
	float3 Vn = normalize(IN.eyeVec);
	float fresnel = GetFresnel(reflectivity, Nn, Vn);

	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(reflectMap, Rn).xyz;
	float3 specColor = reflectColor * (glossiness * fresnel);
	
	float4 baseColor = tex2D(diffMap, IN.texCoord);
	
	float4 finalColor;
	finalColor.rgb = specColor;
	finalColor.a = (1.0f - opacity) * (1.0f - fresnel);
	return finalColor;
}

technique envmap_alpha_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2_Envmap();
		PixelShader = compile ps_2_0 PS_PS2(DiffuseSampler, ReflectSampler);

		CullMode = none;
		
		AlphaBlendEnable = true;
		BlendOp = Add;		
		SrcBlend = One;
		DestBlend = SrcAlpha;
	}
}