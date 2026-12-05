// final fragment
// .dat

float4x4 mViewProjTranspose;
float4x4 mShadowTranspose;

void fShadowMap(	in float3 vInPos : r_Pos,
				//in float3 vInNormal : r_Normal,
				in float4 vInDiffuse : r_Diffuse,
				in float2 vInUv0 : TEXCOORD0,
				in float2 vInUv1 : TEXCOORD1,
				out float4 vOutPos : POSITION,
				out float4 vOutColor : COLOR,
				out float2 vOutUv0 : TEXCOORD0,
				out float2 vOutUv1 : TEXCOORD1,
				out float4 outShadow : TEXCOORD2,
				out float2 ShadowTexC : TEXCOORD3 )
{
	vOutPos = mul(float4(vInPos,1),mViewProjTranspose);
	vOutColor = vInDiffuse;
	
	vOutUv0 = vInUv0;
	vOutUv1 = vInUv1;
	outShadow = mul(float4(vInPos,1), mShadowTranspose);
	
	ShadowTexC = 0.5 * outShadow.xy / outShadow.w + float2( 0.5, 0.5 );
    ShadowTexC.y = 1.0f - ShadowTexC.y;
    
};

vertexfragment fsh_shadowmap = compile_fragment vs_2_0 fShadowMap();
