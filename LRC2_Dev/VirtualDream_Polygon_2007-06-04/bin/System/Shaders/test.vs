// shader for render lightshaft sampling planes
// Ilya Frolov, 5.09.05

float4x4 mView : register( c0 );			// transpose( View Matrix )
float4x4 mProj : register( c4 );			// projection matrix
float4 vMinBounds : register( c8 );			//
float4 vSizeBounds : register( c9 );		//


void main( 	in  float4 inPos : POSITION0,
		out float4 outPos :POSITION0,
		out float4 outTransformPos : TEXCOORD0 )
{
	outPos = ( vSizeBounds * inPos ) + vMinBounds;
	outPos.w = 1;
	outTransformPos = mul(outPos, mView);
}