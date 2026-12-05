float4x4 mWorldViewTranspose;
float4x4 mProjTranspose;
float3 vLightDirDirection0;
float4 vHelper;

void vs_main(	in float4 inPosVertex  : POSITION0,
				in float4 inColor : COLOR,
				in float3 inUV : TEXCOORD0,
				in float4 inH	: TEXCOORD1,
				out float4 outPos : POSITION0,
				out float4 outColor : COLOR0,
				out float2 outUV : TEXCOORD0)
{
	
	float fAngle = inH.x + cos(vHelper.x+inH.z)*0.2f;
	float3 inVPos = {sin(fAngle),cos(fAngle),0};
	
	vLightDirDirection0 = mul(vLightDirDirection0, (float3x3)mWorldViewTranspose);
	outUV = inUV;	
	float fLight = dot(inVPos, vLightDirDirection0)*0.5f + 0.5;
	outColor.xyz = min(fLight*inH.w+0.2f,1);
	outColor.w = 1;
	
	outPos = mul(inPosVertex, mWorldViewTranspose);
	inVPos.z = inUV.z;
	outPos.xyz += inVPos * inH.y;
	outPos = mul(outPos, mProjTranspose);
}