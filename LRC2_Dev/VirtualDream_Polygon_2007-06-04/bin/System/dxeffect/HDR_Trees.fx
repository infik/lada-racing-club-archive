texture BaseTexture : TEX0;
//texture Tex_Shadowmap : SHADOWMAP;

sampler2D BaseSampler = sampler_state
{
	Texture = <BaseTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};



float4x4 WorldViewProjection : WorldViewProjection;
float4x4 mViewProjTranspose : mViewProjTranspose;
float4x4 mWorldT : WORLDTRANSPOSE;

float4x4 mShadowTranspose : SHADOWTRANSPOSE;
float4 vLightDirAmbient0 : AMBIENT;
float4 vLightDirDirection0 : DIRECTION;
float4 vLightDirColor0  : DIFFUSE;


float hdrScale: HDRScale = 1.0f;
float hdrGamma: HDRGamma = 1.0f;


struct a2v 
{
    float4 pos			: POSITION;
	float3 normal		: NORMAL;
    float4 color		: COLOR0;
	float2 uv			: TEXCOORD0;
};

struct v2f
{
	float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 uv		: TEXCOORD0;
};


v2f VSMain(a2v IN)
{
	v2f OUT;
	OUT.hpos = mul(IN.pos,WorldViewProjection);
	float4 color = (vLightDirAmbient0 + vLightDirColor0*max(dot(IN.normal,-vLightDirDirection0),0));
	OUT.color = color * 0.3 + float4 (0.5,0.5,0.5,1) * 0.7;
	OUT.uv = IN.uv;
	return OUT;
}

float4 PSMain(v2f IN) : COLOR
{	
	//return float4(1,1,1,1);
	float4 baseColor = tex2D(BaseSampler,IN.uv);
	float4 vColor = baseColor*IN.color;
	
	vColor = vColor * (0.9 + hdrScale);
	vColor.a = baseColor.a;
	

	return vColor;
}

technique MainTech
{
	pass p0
	{		
		AlphaBlendEnable = false;
		AlphaTestEnable = true;
		AlphaRef = 132;
		AlphaFunc = Greater;
		ZEnable = true;
		ZWriteEnable = true;
		CullMode = ccw;

//Texture[0] = <Tex_Diffuse>;
//Texture[1] = <Tex_Shadowmap>;

		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();
	}

}
