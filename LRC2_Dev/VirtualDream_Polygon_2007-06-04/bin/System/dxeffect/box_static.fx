texture tex0 : TEX0;
texture tex1 : TEX1;
texture tex2 : TEX2;
texture tex3 : TEX3;

float4x4 World : WORLD;
float4x4 WorldViewProjection : WorldViewProjection;
float4x4 mViewProjTranspose : mViewProjTranspose;
float4 vLightDirAmbient0 : AMBIENT;
float4 vLightDirDirection0 : DIRECTION;
float4 vLightDirColor0  : DIFFUSE;

#define MAX_BONES 20
float4x3 mWorldArrayTranspose[MAX_BONES] : BONESMATRIX;


struct a2v 
{
	float4 pos	: POSITION;
	float3 normal 	: NORMAL;
	float4 tangent 	: TANGENT;
	float4 binormal	: BINORMAL;
    float4 color	: COLOR0;
	float3 uv	: TEXCOORD0;
	float3 uv1	: TEXCOORD1;
	float3 uv2	: TEXCOORD2;
};

struct v2f
{
	float4 hpos	: POSITION;
	float4 color : COLOR0;
    float3 uv	: TEXCOORD0;
	float3 uv1	: TEXCOORD1;
	float3 uv2	: TEXCOORD2;
	float3 Tan_WTMX : TEXCOORD5;
	float3 Tan_WTMY : TEXCOORD6;
	float3 Tan_WTMZ : TEXCOORD7;
};


v2f VSMain(a2v IN)
{
	v2f OUT;
	OUT.hpos = mul(IN.pos,WorldViewProjection);
	
	float3 vNormal;	
	float3 vTangent;	
	float3 vBinormal;	
	vNormal = mul(IN.normal,World);
	vTangent = mul(IN.tangent,World);
	vBinormal = mul(IN.binormal,World);

	OUT.Tan_WTMX = float3(vTangent.x,vBinormal.x,vNormal.x);
	OUT.Tan_WTMY = float3(vTangent.y,vBinormal.y,vNormal.y);
	OUT.Tan_WTMZ = float3(vTangent.z,vBinormal.z,vNormal.z);
		
	OUT.uv = IN.uv;
	OUT.uv1 = IN.uv1;
	OUT.uv2 = IN.uv2;
	OUT.color = IN.color;
	return OUT;
}

sampler2D smpDiffuse : register(s0);
//sampler2D smpSpecularMap : register(s1);
sampler2D smpNormalMap : register(s1);
//sampler2D smpEnvMap : register(s3);

float4 PSMain(v2f In) : COLOR
{
	float4 vColor;
	vColor = tex2D(smpDiffuse,In.uv)*In.color;
	float4 vNormal;
	float4 vNMap;
	vNMap = tex2D(smpNormalMap,In.uv)*2-1;
	vNMap.x = -vNMap.x;
	vNormal.x = dot(vNMap.xyz,In.Tan_WTMX);
	vNormal.y = dot(vNMap.xyz,In.Tan_WTMY);
	vNormal.z = dot(vNMap.xyz,In.Tan_WTMZ);

	vNormal.w = 1.0f;
	
	//vColor = (vLightDirAmbient0 + max(dot(vNormal,-vLightDirDirection0),0) * vLightDirColor0);
	vColor = max(dot(vNormal,-vLightDirDirection0),0);
	vColor.w = 1;
	//vColor = float4(In.uv2,1);
	return vColor;
}


technique ManTech
{
	pass p0
	{
		
		VertexShader = compile vs_2_0 VSMain();
		PixelShader = compile ps_2_0 PSMain();

		Texture[0] = <tex0>;
		Texture[1] = <tex1>;
		Texture[2] = <tex2>;
		Texture[3] = <tex3>;
	}
}