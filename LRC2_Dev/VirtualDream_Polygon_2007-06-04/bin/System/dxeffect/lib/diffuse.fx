//--------------------------------------------------------------------------------------
float4x4	WorldViewProjection : WORLDVIEWPROJECTION;

texture		diffuse_texture : TEX0;
sampler2D	diffuse = sampler_state
{
	Texture = <diffuse_texture>;
};

//--------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------
struct	VS_INPUT
{
	float4	vPos : POSITION;
	float2	vUV  : TEXCOORD0;
	float4	vColor : COLOR;
};

//--------------------------------------------------------------------------------------
struct	VS_OUTPUT
{
	float4	vPos : POSITION0;
	float2	vUV  : TEXCOORD0;	
	float4	vColor : COLOR;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input, uniform bool UseTexture = true)
{
	VS_OUTPUT	output;
	output.vPos = mul(input.vPos, WorldViewProjection);
	if (UseTexture)
		output.vUV  = input.vUV;
	else
		output.vUV  = float2(0, 0);
	output.vColor = input.vColor;
	return	output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in VS_OUTPUT input, out float4 vColor : COLOR, 
		  uniform bool UseTexture  = true,
	      uniform bool UseObjColor = false, 
	      uniform float4 ObjColor = float4(1.0, 1.0, 1.0, 1.0) )
{
	vColor = input.vColor;
	
	if (UseTexture)
		vColor *= tex2D(diffuse, input.vUV);

	if (UseObjColor)
		vColor *= ObjColor;
}
