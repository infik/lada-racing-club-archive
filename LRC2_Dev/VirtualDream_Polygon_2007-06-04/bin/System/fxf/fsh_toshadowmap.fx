// final fragment for render object in shadow map
// .dat

float4x4 mViewProjTranspose;

void fToShadowMap(	in float3 vInPos : r_Pos,
					in float2 vInUv0  : TEXCOORD0,
					out float4 vOutPos : POSITION,
					out float2 vDepth : TEXCOORD0,
					out float2 vUv0 : TEXCOORD1 )
{
	vOutPos = mul(float4(vInPos,1),mViewProjTranspose);
	//output.Depth.x = (output.pos.z - vVector.x)/vVector.y;
	vDepth.xy = vOutPos.zw;
	vUv0 = vInUv0;
};

vertexfragment fsh_toshadowmap = compile_fragment vs_2_0 fToShadowMap();
