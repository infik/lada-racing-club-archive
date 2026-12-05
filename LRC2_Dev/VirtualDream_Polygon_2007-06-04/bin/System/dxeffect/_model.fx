texture Tex_Diffuse : TEX0;
texture Tex_Shadowmap : SHADOWMAP;

float4x4 mWVP : WorldViewProjection;
float4x4 mShadowTranspose : SHADOWTRANSPOSE;

float4 vLightDirAmbient0 : AMBIENT;
float4 vLightDirDirection0 : DIRECTION;
float4 vLightDirColor0  : DIFFUSE;

sampler2D smpDiffuse : register( s0 );
sampler2D smpShadowMap : register( s1 );



void VSMain(	in float3 vInPos : POSITION,
				out float4 vColor : TEXCOORD0,
				out float4 vPos : POSITION)
{
	vPos = mul(float4(vInPos,1),mWVP);
	vColor = vPos;
}


float4 PSMain( in float4 vColor : TEXCOORD0) : COLOR
{	
	return vColor;
}

technique MainTech
{
	pass p0
	{		
		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();

		Texture[0] = <Tex_Diffuse>;
		Texture[1] = <Tex_Shadowmap>;
		AlphaBlendEnable = false;
	}
}
