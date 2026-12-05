// shader for render terrain

float4x4 mWVPTranspose;
//float4x4 mShadowTranspose;
float4 vMainLightDir;

struct VS_INPUT
{
	float4 pos : POSITION;
	float4 normal : NORMAL;
	float4 diffuse : COLOR;
	float2 UV0 : TEXCOORD0;
};

struct VS_OUTPUT
{
	float4 pos : POSITION;
	float4 color : COLOR;
	float2 UV0 : TEXCOORD0;
	float2 intense : TEXCOORD2;
//	float2 ShadowTexC : TEXCOORD3;
//	float4 outShadow : TEXCOORD4;
};

VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT output;
	output.pos = mul(input.pos,mWVPTranspose);
//	output.outShadow = mul(input.pos,mShadowTranspose);

	output.color = input.diffuse;
	output.UV0 = input.UV0;
	output.intense.x = saturate(dot(input.normal,vMainLightDir))*input.diffuse.z;
	//output.intense.x = input.diffuse.z;

	//output.intense.x = dot(input.normal,vMainLightDir);
	output.intense.y = 1.0f;

//	output.ShadowTexC = 0.5 * output.outShadow.xy / output.outShadow.w + float2( 0.5, 0.5 );
//    	output.ShadowTexC.y = 1.0f - output.ShadowTexC.y;

	return output;
}
