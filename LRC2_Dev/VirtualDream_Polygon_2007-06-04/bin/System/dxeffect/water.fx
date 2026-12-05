float4 ClearColor : DIFFUSE = {0.0, 0.6, 0.8, 1.0};
float ClearDepth
<
	string UIWidget = "none";
> = 1.0;


float Script : STANDARDSGLOBAL <
    string UIWidget = "none";
    string ScriptClass = "sceneorobject";
    string ScriptOrder = "standard";
    string ScriptOutput = "color";
    string Script = "Technique=Technique?water_ffp:water_ps1:water_ps2";
> = 0.8;


//------------------------------------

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

float reflectivity
<
    string UIName = "Reflectivity";
	string UIWidget = "Slider";
	float UIMin = 0.0f;
	float UIStep = 0.05f;
	float UIMax = 1.0f;
> = 0.2f;

float2 textureScale
<
    string UIName = "Texture scale";
> = { 8.0, 4.0 };

float2 bumpSpeed
<
    string UIName = "Bumpmap translation speed";
> = { -0.01, 0.0 };

float time : Time < string UIWidget = "none"; >;

float3 deepColor
<
    string UIName = "Deep Water Color";
	string UIWidget = "Color";
> = { 0.0, 0.2, 0.6 };

float3 shallowColor
<
    string UIName = "Shallow Water Color";
	string UIWidget = "Color";
> = { 0.0, 0.4, 0.6 };

//------------------------------------

texture BaseTexture : TEX0
<
	string ResourceName = "default_color.dds";
	string ResourceType = "2D";
>;

texture ReflectTexture : TEX1
<
	string ResourceName = "default_reflection.dds";
	string ResourceType = "CUBE";
>;

texture FresnelTexture
<
	string ResourceType = "CUBE";
    string function = "fresnel_vals";
    string UIWidget = "None";
    string Format = "A8R8G8B8";
    int width = 256;
    int height = 256;
    int depth = 256;
>;

float4 fresnel_vals(float3 pos : POSITION) : COLOR
{
	const float reflectivity = 0.2f;
	const float3 deepColor = float3(0.0, 0.2, 0.6);
	const float3 shallowColor = float3(0.0, 0.4, 0.6);

	float3 Nn = normalize(pos);
	float3 Vn = float3(0.0f, 0.0f, -1.0f);
	
	float v_dot_n = max(dot(Vn, Nn), 0.0);
	float fresnel = GetFresnel(reflectivity, v_dot_n);

	float3 waterColor = lerp(shallowColor, deepColor, v_dot_n);
	
    return float4(waterColor, fresnel);
}

texture WavesTextureRT : RENDERCOLORTARGET
< 
	float2 Dimensions = { 512, 512 };
    int MIPLEVELS = 1;
    string format = "X8R8G8B8";
    string UIWidget = "None";
>;

texture WavesDepthStencilRT : RENDERDEPTHSTENCILTARGET
<
	float2 Dimensions = { 512, 512 };
    string format = "D24S8";
    string UIWidget = "None";
>;

texture WavesTexture : TEX2
<
	string ResourceName = "waves2.dds";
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

sampler2D WavesSamplerPS1 = sampler_state
{
	Texture = <WavesTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D WavesSampler = sampler_state
{
	Texture = <WavesTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

//------------------------------------

void VS_GetWaveUVs(float2 TexCoord, float time, out float2 uvWave0, out float2 uvWave1, out float2 uvWave2)
{
	uvWave0 = TexCoord + time*bumpSpeed;
	uvWave1 = TexCoord*2.0 + time*bumpSpeed*4.0;
	uvWave2 = TexCoord*4.0 + time*bumpSpeed*8.0;
}

float3x3 VS_GetViewLookAtMtx(float3 viewPos)
{
    float3 vecZ = normalize(viewPos);
    float3 vecX = normalize(cross(float3(0.0, 1.0, 0.0), vecZ));
    float3 vecY = cross(vecZ, vecX);
	return float3x3(vecX, vecY, vecZ);
}

//------------------------------------

struct vertexOutput_FFP {
	float4 hpos : POSITION;
	float3 texCoord0 : TEXCOORD0;
	float3 texCoord1 : TEXCOORD1;
};

vertexOutput_FFP VS_FFP(vertexInputTangent IN, uniform float time)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Rn = reflect(-Vn, Nn);

	float3 vTn, vBn, vNn;
	float3 vPos = VS_GetViewTBN(Position, IN.Normal, IN.Tangent, IN.Binormal, vTn, vBn, vNn);
	
	float3x3 mtx = VS_GetViewLookAtMtx(vPos);
	float3 vlNn = mul(mtx, vNn);

	vertexOutput_FFP OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord0 = vlNn;
	OUT.texCoord1 = Rn;
	return OUT;
}


technique water_ffp
<
	string Script = "ClearSetColor=ClearColor;"
					"ClearSetDepth=ClearDepth;"
					"Clear=Color;"
					"Clear=Depth;"
					"Pass=p0;";
>
{
    pass p0
    <
    	string Script = "Draw=Geometry;";
    >
    {		
		VertexShader = compile vs_1_1 VS_FFP(time);
		
		Texture[0] = <FresnelTexture>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

		Texture[1] = <ReflectTexture>;
  		MinFilter[1] = Linear;
  		MagFilter[1] = Linear;
  		MipFilter[1] = Linear;


		ColorOp[0] = SelectArg1;
		ColorArg1[0] = Texture;
		
		ColorOp[1] = BlendCurrentAlpha;
		ColorArg1[1] = Texture;
		ColorArg2[1] = Current;
	}

}

//------------------------------------
struct vertexOutput_PS1_RT0 {
	float4 hpos : POSITION;
	float2 uvWave0 : TEXCOORD0;
	float2 uvWave1 : TEXCOORD1;
	float2 uvWave2 : TEXCOORD2;
};

vertexOutput_PS1_RT0 VS_PS1_RT0(float3 Position : POSITION, float2 TexCoord : TEXCOORD0, uniform float time)
{
    vertexOutput_PS1_RT0 OUT;
	OUT.hpos = float4(Position, 1.0);
	VS_GetWaveUVs(TexCoord, time, OUT.uvWave0.xy, OUT.uvWave1.xy, OUT.uvWave2.xy);
	return OUT;

}

float4 PS_PS1_RT0(vertexOutput_PS1_RT0 IN, uniform sampler2D wavesMap) : COLOR
{
    float3 n0 = tex2D(wavesMap, IN.uvWave0.xy)*2.0-1.0;
    float3 n1 = tex2D(wavesMap, IN.uvWave1.xy)*2.0-1.0;
    float3 n2 = tex2D(wavesMap, IN.uvWave2.xy)*2.0-1.0;

	float3 norm = (n0+n1)/2;//(n0 + n1 + n2)/3;
	norm = (norm + n2)/2;
	return float4((norm + 1)*0.5, 1.0f);
}

//------------------------------------
struct vertexOutput_PS1_P0 {
	float4 hpos : POSITION;
	float2 texCoord : TEXCOORD0;
	float3 tangentRowX : TEXCOORD1;
	float3 tangentRowY : TEXCOORD2;
	float3 tangentRowZ : TEXCOORD3;
};

vertexOutput_PS1_P0 VS_PS1_P0(vertexInputTangent IN, uniform float time)
{
	float4 Position = float4(IN.Position.xyz, 1.0);

	float3 vTn, vBn, vNn;
	float3 vPos = VS_GetViewTBN(Position, IN.Normal, IN.Tangent, IN.Binormal, vTn, vBn, vNn);
	
	float3x3 mtx = VS_GetViewLookAtMtx(vPos);
	
	float3x3 tangentMtx = float3x3(vTn, vBn, vNn);
	float3x3 tangentMtxT = mul(mtx, transpose(tangentMtx));
	
    vertexOutput_PS1_P0 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord = textureScale * IN.UV0;
	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];
	return OUT;
}

//------------------------------------
struct vertexOutput_PS1_P1 {
	float4 hpos : POSITION;
	float2 texCoord : TEXCOORD0;
	float4 tangentRowX : TEXCOORD1;
	float4 tangentRowY : TEXCOORD2;
	float4 tangentRowZ : TEXCOORD3;
};


vertexOutput_PS1_P1 VS_PS1_P1(vertexInputTangent IN, uniform float time)
{
	float4 Position = float4(IN.Position.xyz, 1.0);

	float3 Nn, Vn, Ln;
	VS_GetWorldNVL(Position, IN.Normal, Nn, Vn, Ln);
	float3 Tn, Bn;
	VS_GetWorldTB(IN.Tangent, IN.Binormal, Tn, Bn);
	
	float4x3 tangentMtx = float4x3(Tn, Bn, Nn, Vn);
	float3x4 tangentMtxT = transpose(tangentMtx);
	
    vertexOutput_PS1_P1 OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord = textureScale * IN.UV0;
	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];
	return OUT;
}



technique water_ps1
<
	string Script = "ClearSetColor=ClearColor;"
					"ClearSetDepth=ClearDepth;"
					"Clear=Color;"
					"Clear=Depth;"
					"Pass=rt0;"
					"Pass=p0;"
					"Pass=p1;";
>
{
	pass rt0
	<
    	string Script = "RenderColorTarget0=WavesTextureRT;"
    					"RenderDepthStencilTarget=WavesDepthStencilRT;"
    					"Draw=Buffer;";
    >
    {
		VertexShader = compile vs_1_1 VS_PS1_RT0(time);
		PixelShader = compile ps_1_1 PS_PS1_RT0(WavesSamplerPS1);
    
		cullmode = none;
		ZEnable = false;
		ZWriteEnable = false;
		AlphaBlendEnable = false;
    }
    
    pass p0
    <
    	string Script = "RenderColorTarget0=;"
    					"RenderDepthStencilTarget=;"
    					"Draw=Geometry;";
    >
    {		
		VertexShader = compile vs_1_1 VS_PS1_P0(time);

		PixelShader = asm { ps.1.1
			tex t0
			texm3x3pad t1, t0_bx2
			texm3x3pad t2, t0_bx2
			texm3x3tex t3, t0_bx2
			mov r0, t3
		};


		Texture[0] = <WavesTextureRT>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

		Texture[3] = <FresnelTexture>;
  		MinFilter[3] = Linear;
  		MagFilter[3] = Linear;
  		MipFilter[3] = Linear;
  		
		//ColorWriteEnable = Alpha;
	}
	
    pass p1
    <
    	string Script = "RenderColorTarget0=;"
    					"RenderDepthStencilTarget=;"
    					"Draw=Geometry;";
    >
    {		
		VertexShader = compile vs_1_1 VS_PS1_P1(time);

		PixelShader = asm { ps.1.1
			tex t0
			texm3x3pad t1, t0_bx2
			texm3x3pad t2, t0_bx2
			texm3x3vspec t3, t0_bx2
			mov r0, t3
		};


		Texture[0] = <WavesTextureRT>;
  		MinFilter[0] = Linear;
  		MagFilter[0] = Linear;
  		MipFilter[0] = Linear;

		Texture[3] = <ReflectTexture>;
  		MinFilter[3] = Linear;
  		MagFilter[3] = Linear;
  		MipFilter[3] = Linear;

		ZFunc = equal;

		AlphaBlendEnable = true;
		
		BlendOp = Add;
		SrcBlend = DestAlpha;
		DestBlend = InvDestAlpha;
	}
}

//------------------------------------

struct vertexOutput_PS2 {
	float4 hpos : POSITION;
	float2 texCoord : TEXCOORD0;
	float4 tangentRowX : TEXCOORD1;
	float4 tangentRowY : TEXCOORD2;
	float4 tangentRowZ : TEXCOORD3;
	
	float2 uvWave0 : TEXCOORD5;
	float2 uvWave1 : TEXCOORD6;
	float2 uvWave2 : TEXCOORD7;
};


vertexOutput_PS2 VS_PS2(vertexInputTangent IN, uniform float time)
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
	OUT.texCoord = IN.UV0;
	OUT.tangentRowX = tangentMtxT[0];
	OUT.tangentRowY = tangentMtxT[1];
	OUT.tangentRowZ = tangentMtxT[2];

	VS_GetWaveUVs(textureScale * IN.UV0, time, OUT.uvWave0.xy, OUT.uvWave1.xy, OUT.uvWave2.xy);
	return OUT;
}


float4 PS_PS2(vertexOutput_PS2 IN, 
	uniform sampler2D baseMap, 
	uniform samplerCUBE reflectMap, 
	uniform sampler2D wavesMap) : COLOR
{
    float3 n0 = tex2D(wavesMap, IN.uvWave0.xy)*2.0-1.0;
    float3 n1 = tex2D(wavesMap, IN.uvWave1.xy)*2.0-1.0;
    float3 n2 = tex2D(wavesMap, IN.uvWave2.xy)*2.0-1.0;

	float3 norm = n0 + n1 + n2;
	
	float3 Nn;
	Nn.x = dot(IN.tangentRowX.xyz, norm);
	Nn.y = dot(IN.tangentRowY.xyz, norm);
	Nn.z = dot(IN.tangentRowZ.xyz, norm);
	Nn = normalize(Nn);
	
	float3 Vn = normalize(float3(IN.tangentRowX.w, IN.tangentRowY.w, IN.tangentRowZ.w));

	float v_dot_n = max(dot(Vn, Nn), 0.0f);
	float fresnel = GetFresnel(reflectivity, v_dot_n);
	
	//diffuse
	float3 waterColor = lerp(shallowColor, deepColor, v_dot_n);

	//reflect
	float3 Rn = reflect(-Vn, Nn);
	float3 reflectColor = texCUBE(reflectMap, Rn).xyz;
	reflectColor *= glossiness;

	//final
	
	float4 finalColor;
	finalColor.rgb = lerp(waterColor, reflectColor, fresnel);
	finalColor.a = 1.0;//fresnel;
	return finalColor;
}

technique water_ps2
<
	string Script = "ClearSetColor=ClearColor;"
					"ClearSetDepth=ClearDepth;"
					"Clear=Color;"
					"Clear=Depth;"
					"Pass=p0;";
>
{
    pass p0
    <
    	string Script = "Draw=Geometry;";
    >
    {		
		VertexShader = compile vs_2_0 VS_PS2(time);
		PixelShader = compile ps_2_0 PS_PS2(BaseSampler, ReflectSampler, WavesSampler);
		
		//AlphaBlendEnable = true;
		//BlendOp = Add;
		//SrcBlend = One;
		//DestBlend = InvSrcAlpha;
	}
}
