
float4x4 mViewTranspose;
float4x4 mProjTranspose;

void vs_main(	in float4 inPosVertex  : POSITION0,
				in float3 inPosPoly : TEXCOORD0,
				in float2 inUV : TEXCOORD1,
				out float4 outPos : POSITION0,
				out float4 outColor : COLOR0,
				out float2 outUV : TEXCOORD0)
{
	outPos = mul(float4(inPosPoly,1),mViewTranspose);
	outPos.xy += inPosVertex.xy;
	outPos = mul(outPos,mProjTranspose);
	/*
	mInvViewTranspose._41 = inPosPoly.x; mInvViewTranspose._42 = inPosPoly.y; mInvViewTranspose._43 = inPosPoly.z;
	float4 vGlobalPos;
	inPosVertex = mul( inPosVertex, mInvViewTranspose );
	vGlobalPos = mul( inPosVertex, mViewTranspose );
	outPos = mul(vGlobalPos, mProjTranspose );
	*/
	outUV = inUV;	
	outColor = 1;	
}