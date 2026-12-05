float fLMWidth;
float fLMHeight;
float4 vColor;

void vs_main(in float4 inPosVertex  : POSITION0, in float4 inColor : COLOR, in float2 inUV : TEXCOORD0,
				out float4 outPos : POSITION0, out float4 outColor : COLOR0, out float2 outUV : TEXCOORD0)
{
	fLMWidth = 128.0f;
	fLMHeight = 128.0f;
	outPos = inPosVertex;
	outPos.x = (inUV.x - 0.5f)*2.0f;//inPosVertex.x;//*100.0f;//inUV.x*fLMWidth;
	outPos.y = (inUV.y - 0.5f)*2.0f;//inPosVertex.y;//*100.0f;//inUV.y*fLMHeight;
	outPos.z = 0.5f;
	//outPos.w = 0.0f;
	outUV = inUV;
	outColor = inPosVertex.z;//vColor;
}

/*
// Vertex shader for rendering object to shadow map texture

matrix mWVPTranspose : register(c1);
float4 vVector : register(c5);

//vector vColor = {1.0f,1.0f,1.0f,1.0f};

struct VS_INPUT
{
	float4 pos : POSITION;
};

struct VS_OUTPUT
{
	float4 pos : POSITION;
	//vector diffuse : COLOR;
	float2 Depth : TEXCOORD0;
};


VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT output;
	output.pos = mul(input.pos,mWVPTranspose);
	//output.Depth.x = (output.pos.z - vVector.x)/vVector.y;
	output.Depth.x = output.pos.z;
	output.Depth.y = 0.0f;
	return output;
}
*/