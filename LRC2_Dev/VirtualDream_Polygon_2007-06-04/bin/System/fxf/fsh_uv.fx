//
// .dat
void fUv(	in float2 vInUv0 : TEXCOORD0,
			in float2 vInUv1 : TEXCOORD1,
			in float2 vInUv2 : TEXCOORD2,
			in float2 vInUv3 : TEXCOORD3,
			out float2 vOutUv0 : TEXCOORD0,
			out float2 vOutUv1 : TEXCOORD1,
			out float2 vOutUv2 : TEXCOORD2,
			out float2 vOutUv3 : TEXCOORD3 )
{
	vOutUv0 = vInUv0;
	vOutUv1 = vInUv1;
	vOutUv2 = vInUv2;
	vOutUv3 = vInUv3;
};

vertexfragment fsh_uv = compile_fragment vs_2_0 fUv();