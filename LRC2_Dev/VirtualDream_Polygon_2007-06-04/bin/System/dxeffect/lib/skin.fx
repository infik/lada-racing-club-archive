//--------------------------------------------------------------------------------------
float4x4	WorldViewProjection : WORLDVIEWPROJECTION;
row_major	float3x4 	Bones[70]			: BONESMATRICES;

texture		DiffuseMap : TEX0;
sampler2D	diffuse = sampler_state
{
	Texture = <DiffuseMap>;
	MaxMipLevel = 1;
	MaxAnisotropy = 16;
	MagFilter = ANISOTROPIC;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	vPos : POSITION;
	float2	vUV  : TEXCOORD0;	
	float4  vBlendWeights    : BLENDWEIGHT;
	float4  vBlendIndices    : BLENDINDICES;
};

//--------------------------------------------------------------------------------------
struct	VS_OUTPUT
{
	float4	vPos : POSITION0;
	float2	vUV  : TEXCOORD0;
};

//--------------------------------------------------------------------------------------
float3x4	SkinMatrix(in float4 BlendWeights, in float4 BlendIndices)
{
	float3x4	skin = {float3(0.0f.xxx), float3(0.0f.xxx), float3(0.0f.xxx), float3(0.0f.xxx)};
	
	for(int i = 0; i < 4; ++i)
		skin += Bones[BlendIndices[i]] * BlendWeights[i];
	return	skin;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT	output;
	float3x4 mSkin = SkinMatrix(input.vBlendWeights, input.vBlendIndices);
	
	float4	sPos = float4(mul(mSkin, input.vPos), 1.0);
	output.vPos = mul(sPos, WorldViewProjection);
	output.vUV  = input.vUV;
	output.vUV.y = 1.0f - output.vUV.y;
	
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in VS_OUTPUT input, out float4 vColor : COLOR)
{
	vColor = tex2D(diffuse, input.vUV);
}
