
float4x4	mViewTranspose;		//:	register( c0 );
float4x4	mProjTranspose;		//:	register( c4 );
float4		vCamPos;			//:	register( c8 );
float4		vDist;				//:	register( c9 );	//  max distanse
float4x4	mInvViewTranspose;	//:	register( c10 );

void vs_main(	in float4 inPosVertex  : POSITION0,
				in float4 inPosPoly : TEXCOORD0,
				in float2 inUV : TEXCOORD1,
				out float4 outPos : POSITION0,
				out float4 outColor : COLOR0,
				out float2 outUV : TEXCOORD0)
{

	if ( inPosVertex.y != 0 ) inPosVertex.x = inPosVertex.x + (cos( vDist.z + inPosPoly.z ) * inPosVertex.y*0.1f);
	
	// output bilboard pos
	mInvViewTranspose._41 = inPosPoly.x; mInvViewTranspose._42 = inPosPoly.y; mInvViewTranspose._43 = inPosPoly.z;
	float4 vGlobalPos;
	inPosVertex = mul( inPosVertex, mInvViewTranspose );
	vGlobalPos = mul( inPosVertex, mViewTranspose );
	outPos = mul(vGlobalPos, mProjTranspose );
	
	outUV = inUV;
	
	float4 vDelta = vCamPos - inPosPoly;
	//float l = (vDist.x*vDist.x) + (vDist.y*vDist.y) + (vDist.z*vDist.z);
	float l = length( vDelta );
	
	l = max( l, 0 );
	l = min( l, vDist.y );
	l /= vDist.y;
	
	outColor = 1-l;
	
	//outColor = 1;
}