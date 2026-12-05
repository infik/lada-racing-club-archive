#include "common.fxh"

//------------------------------------

float shininess
<
    string UIName = "Specular Power";
	string UIWidget = "Slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 256.0f;
> = 24.0f;

float glossiness
<
    string UIName = "Specular Coeff";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.1f;
	float UIMax = 1.0f;
> = 0.5f;

float bumpScale
<
    string UIName = "Bump Scale";
	string UIWidget = "Slider";
	float UIMin = -5.0f;
	float UIStep = 0.1f;
	float UIMax = 5.0f;
> = -1.0f;

float depth
<
    string UIName = "Depth";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 5.0f;
> = 1.0f;

//------------------------------------

texture DiffuseTexture : TEX0
<
	//string ResourceName = "default_color.dds";
	string ResourceName = "brickbump.jpg";
	string ResourceType = "2D";
>;

texture NormalTexture : TEX1
<
	//string ResourceName = "default_bump_normal.dds";
	string ResourceName = "brickbump.tga";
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


void Lit_Phong(float3 Nn, float3 Vn, float3 Ln, out float3 diffColor, out float3 specColor)
{
    float3 Hn = normalize(Vn + Ln);

    float4 litV = lit(dot(Ln, Nn), dot(Hn, Nn), shininess);
	float diff = litV.y;
	float spec = litV.z * glossiness;

    diffColor = VMAINLIGHTAMBIENT.rgb + VMAINLIGHTDIFFUSE.rgb * diff;
    specColor = VMAINLIGHTDIFFUSE.rgb * spec;
}

//------------------------------------

vertexOutput_FFP_PS1_DiffSpec VS_FFP_PS1(vertexInputTangent IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetViewNVL(Position, IN.Normal, Nn, Vn, Ln);

	float3 diffColor, specColor;
	Lit_Phong(Nn, Vn, Ln, diffColor, specColor);

	vertexOutput_FFP_PS1_DiffSpec OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.uvBase = IN.UV0;
	OUT.diffColor = diffColor;
	OUT.specColor = specColor;
	return OUT;
}

technique normal_ffp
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

technique normal_ps1
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_FFP_PS1();
		PixelShader = compile ps_1_1 PS_PS1_DiffSpec(DiffuseSampler);
	}
}

//------------------------------------

struct vertexOutput_PS2 {
	float4 hpos : POSITION;
	float3 eyeVec : TEXCOORD0;
	float3 lightVec : TEXCOORD1;
	float2 texCoord : TEXCOORD2;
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

float4 PS_Lit(float3 Vn, float3 Ln, float2 uvBase, uniform sampler2D baseMap, float2 uvNorm, uniform sampler2D normMap)
{
	float3 norm = tex2D(normMap, uvNorm).xyz;
	norm -= 0.5f; norm.xy *= bumpScale;

	float3 Nn = normalize(norm);

	float3 diffColor, specColor;
	Lit_Phong(Nn, Vn, Ln, diffColor, specColor);

	float4 baseColor = tex2D(baseMap, uvBase);
	return PS_MixDiffSpec(baseColor, diffColor, specColor);
}

float4 PS_Normal_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform sampler2D normalMap) : COLOR
{
	float3 Vn = normalize(IN.eyeVec);
	float3 Ln = normalize(IN.lightVec);

	float2 texCoord = IN.texCoord;
	
	return PS_Lit(Vn, Ln, texCoord, baseMap, texCoord, normalMap);
}

float4 PS_Parallax_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform sampler2D paralaxMap) : COLOR
{
	float3 Vn = normalize(IN.eyeVec);
	float3 Ln = normalize(IN.lightVec);

	float2 texCoord = IN.texCoord;
	// parallax code
	float height = (tex2D(paralaxMap, texCoord).w * 0.06 - 0.03) * depth;
	texCoord -= height * Vn.xy;
	
	return PS_Lit(Vn, Ln, texCoord, baseMap, texCoord, paralaxMap);
}

// use linear and binary search
float3 ray_intersect_rm(
      in sampler2D reliefmap,
      in float3 s, 
      in float3 ds)
{
   const int linear_search_steps = 10;
   const int binary_search_steps = 5;
  
   ds /= linear_search_steps;

   for (int i = 0; i < linear_search_steps-1; i++)
   {
		float4 t = tex2D(reliefmap, s);

		if (s.z < t.w)
			s += ds;
   }

   for (int i = 0; i < binary_search_steps; i++)
   {
		ds *= 0.5;
		float4 t = tex2D(reliefmap, s);
		if (s.z < t.w)
			s += 2*ds;
		s -= ds;
   }

   return s;
}

float4 PS_Relief_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform sampler2D reliefMap) : COLOR
{
	float3 Vn = normalize(IN.eyeVec);
	float3 Ln = normalize(IN.lightVec);
	
	float2 texCoord = IN.texCoord;
	// serach start point and serach vector with depth bias
	float3 s = float3(texCoord, 0.0f);
	float3 v = -Vn;
	v.xy *= depth * 0.02 * (2*v.z - v.z*v.z);
	v /= v.z;

	// ray intersect depth map
	float3 tx = ray_intersect_rm(reliefMap, s, v);
	texCoord = tx.xy;
	
	return PS_Lit(Vn, Ln, texCoord, baseMap, texCoord, reliefMap);
}

technique normal_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_Normal_PS2(DiffuseSampler, NormalSampler);
	}
}

technique parallax_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_0 PS_Parallax_PS2(DiffuseSampler, NormalSampler);
	}
}

technique relief_ps2
{
    pass p0 
    {		
		VertexShader = compile vs_2_0 VS_PS2();
		PixelShader = compile ps_2_a PS_Relief_PS2(DiffuseSampler, NormalSampler);
	}
}