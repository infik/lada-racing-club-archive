float4x4 mWVPTranspose;
float4 vTemp;

void vs_main(in float4 inPosVertex  : POSITION0, in float4 inNormal : NORMAL, in float2 inUV : TEXCOORD0,
		out float4 outPos : POSITION0, out float2 outUV : TEXCOORD0)
{

	outPos = inPosVertex;

	outPos.x = (inUV.x - 0.5f)*2.0f;
	outPos.y = (inUV.y - 0.5f)*2.0f;
	outPos.z = 0.5f;
        //outPos.w = 0.0f;

	outUV = inUV;
	//outColor.y = 0;
	//outColor.z = 0;
	//outColor.w = 0;
     
        vTemp = mul(inNormal,mWVPTranspose);   
	outUV.x = vTemp.x;//inPosVertex.x;
	outUV.y = 0.0f;
	//outColor.x = inPosVertex.x;//vColor;
}
