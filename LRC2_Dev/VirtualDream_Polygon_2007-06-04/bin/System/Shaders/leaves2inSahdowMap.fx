float4x4 mWorldViewTranspose;
float4x4 mProjTranspose;
float4 vHelper;

void vs_main(	in float4 inPosVertex  : POSITION0,
				in float3 inUV : TEXCOORD0,
				in float4 inH	: TEXCOORD1,
				out float4 outPos : POSITION0,
				out float2 outDepth : TEXCOORD0,
				out float2 outUV : TEXCOORD1)
{
	
	float fAngle = inH.x + cos(vHelper.x+inH.z)*0.2f;
	float3 inVPos = {sin(fAngle),cos(fAngle),0};
	
	outUV = inUV;
		
	outPos = mul(inPosVertex, mWorldViewTranspose);
	inVPos.z = inUV.z;
	outPos.xyz += inVPos * inH.y;
	outPos = mul(outPos, mProjTranspose);
	outDepth.xy = outPos.zw;
}