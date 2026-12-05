texture tex0 : TEX0;
texture tex1 : TEX1;
texture tex2 : TEX2;
texture tex3 : TEX3;

float4x4 WorldViewProjection : WorldViewProjection;
float4x4 mViewProjTranspose : mViewProjTranspose;
float4 vLightDirAmbient0 : AMBIENT;
float4 vLightDirDirection0 : DIRECTION;
float4 vLightDirColor0  : DIFFUSE;

#define MAX_BONES 20
float4x3 mWorldArrayTranspose[MAX_BONES] : BONESMATRIX;


struct a2v 
{
    float4 pos			: POSITION;
	float3 vInNormal	: NORMAL;
	float3 tangent 		: TANGENT;
	float3 binormal		: BINORMAL;
    float4 color		: COLOR0;
	float2 uv			: TEXCOORD0;
	float2 vInW			: BLENDWEIGHT;
	int3 vInBone		: BLENDINDICES;
	
};

struct v2f
{
	float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 uv		: TEXCOORD0;
   	float3 Tan_WTMX : TEXCOORD5;
	float3 Tan_WTMY : TEXCOORD6;
	float3 Tan_WTMZ : TEXCOORD7;

};


v2f VSMain(a2v IN)
{
	v2f OUT;


	float4 vPos = float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);


	float fLastW = 1.0 - IN.vInW[0] - IN.vInW[1];
	float3 vOutPos = mul(vPos, mWorldArrayTranspose[IN.vInBone[0] ]) * IN.vInW[0];
	vOutPos += mul(vPos, mWorldArrayTranspose[IN.vInBone[1] ]) * IN.vInW[1];
	vOutPos += mul(vPos, mWorldArrayTranspose[IN.vInBone[2] ]) * fLastW;

	vPos = float4(vOutPos.x,vOutPos.y,vOutPos.z,1.0);
	OUT.hpos = mul(float4(vOutPos,1),mViewProjTranspose);

	float3 vOutTanget = mul(IN.tangent, (float3x3)mWorldArrayTranspose[IN.vInBone[0] ]) * IN.vInW[0];
	vOutTanget += mul(IN.tangent, (float3x3)mWorldArrayTranspose[IN.vInBone[1] ]) * IN.vInW[1];
	vOutTanget += mul(IN.tangent, (float3x3)mWorldArrayTranspose[IN.vInBone[2] ]) * fLastW;
	
	float3 vOutBinormal = mul(IN.binormal, (float3x3)mWorldArrayTranspose[IN.vInBone[0] ]) * IN.vInW[0];
	vOutTanget += mul(IN.binormal, (float3x3)mWorldArrayTranspose[IN.vInBone[1] ]) * IN.vInW[1];
	vOutTanget += mul(IN.binormal, (float3x3)mWorldArrayTranspose[IN.vInBone[2] ]) * fLastW;

	float3 vOutNormal = mul(IN.vInNormal, (float3x3)mWorldArrayTranspose[IN.vInBone[0] ]) * IN.vInW[0];
	vOutNormal += mul(IN.vInNormal, (float3x3)mWorldArrayTranspose[IN.vInBone[1] ]) * IN.vInW[1];
	vOutNormal += mul(IN.vInNormal, (float3x3)mWorldArrayTranspose[IN.vInBone[2] ]) * fLastW;
	
	OUT.Tan_WTMX = float3(vOutTanget.x,vOutBinormal.x,vOutNormal.x);
	OUT.Tan_WTMY = float3(vOutTanget.y,vOutBinormal.y,vOutNormal.y);
	OUT.Tan_WTMZ = float3(vOutTanget.z,vOutBinormal.z,vOutNormal.z);

	// copy color and texture coordinates
	OUT.color=1;
	OUT.uv = IN.uv;
	return OUT;
}

sampler2D smpDiffuse : register(s0);
sampler2D smpNormalMap : register(s2);

float4 PSMain(v2f In) : COLOR
{
	float4 vColor;
	//vColor = tex2D(smpDiffuse,In.uv)*In.color;
	float4 vNormal;
	float4 vNMap;
	vNMap = tex2D(smpNormalMap,In.uv)*2-1;
	vNMap.x = -vNMap.x;
	vNormal.x = dot(vNMap.xyz,In.Tan_WTMX);
	vNormal.y = dot(vNMap.xyz,In.Tan_WTMY);
	vNormal.z = dot(vNMap.xyz,In.Tan_WTMZ);
	vNormal.w = 1.0f;
	
	float fDiffuse = dot(vNormal,-vLightDirDirection0);

	vColor = max(vLightDirColor0 * fDiffuse,0);
	vColor += max(vLightDirAmbient0*(-fDiffuse),0);
	
	//vColor = vColor * tex2D(smpDiffuse,In.uv);
	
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