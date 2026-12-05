float fLMWidth;
float fLMHeight;
float4 vColor;
//float4x4 mWVPTranspose;
float4x4 mWVPTranspose;
float4 vTemp;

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
	outColor.y = 0;
	outColor.z = 0;
	outColor.w = 0;

	vTemp = mul(inPosVertex,mWVPTranspose);   
	outUV.x = vTemp.z;//inPosVertex.x;
//	outUV.x = inPosVertex.z;
	outUV.y = 0.0f;

	outColor.x = inPosVertex.z;//vColor;
}
