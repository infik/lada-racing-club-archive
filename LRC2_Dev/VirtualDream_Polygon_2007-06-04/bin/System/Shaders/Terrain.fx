// shader for render terrain

matrix mWorldViewProj : register(c1);
matrix mLightCom : register(c5);
float4 vVector : register(c9);


struct VS_INPUT
{
	float4 pos : POSITION;
	float4 diffuse : COLOR;
};

struct VS_OUTPUT
{
	float4 pos : POSITION;
	float4 lightpos : TEXCOORD0;
	float4 color : COLOR;
};

VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT output;
	output.pos = mul(input.pos,mWorldViewProj);
	output.lightpos = mul(input.pos,mLightCom);
	
	output.lightpos.z = (output.lightpos.z - vVector.x)/vVector.y;
	output.color = input.diffuse;
	return output;
}