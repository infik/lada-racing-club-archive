//
// .dat
float4 vTexUvTrans [4];
float4x4 mTexTransform [4];


void fUvTransform(	
			in float2 vInUv0 : TEXCOORD0,
			in float2 vInUv1 : TEXCOORD1,
			in float2 vInUv2 : TEXCOORD2,
			in float2 vInUv3 : TEXCOORD3,
			out float2 vOutUv0 : TEXCOORD0,
			out float2 vOutUv1 : TEXCOORD1,
			out float2 vOutUv2 : TEXCOORD2,
			out float2 vOutUv3 : TEXCOORD3 )
{
	//vOutUv1 = vInUv1;
	vOutUv0 = mul(vInUv0 + vTexUvTrans[0].xy, mTexTransform[0]) + vTexUvTrans[0].zw;
	vOutUv1 = mul(vInUv1 + vTexUvTrans[1].xy, mTexTransform[1]) + vTexUvTrans[1].zw;
	vOutUv2 = mul(vInUv2 + vTexUvTrans[2].xy, mTexTransform[2]) + vTexUvTrans[2].zw;
	vOutUv3 = mul(vInUv3 + vTexUvTrans[3].xy, mTexTransform[3]) + vTexUvTrans[3].zw;
};

vertexfragment fsh_uv_transform = compile_fragment vs_2_0 fUvTransform();