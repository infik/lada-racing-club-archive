// final fragment in "Death" shader
// .dat
float4x4 mViewProjTranspose;
float4x4 mViewTranspose;

void fFinalDeath(	in float3 vInPos : r_Pos,
				in float3 vInNormal : r_Normal,
				in float4 vInDiffuse : r_Diffuse,
				in float2 vInUv0 : TEXCOORD0,
				in float2 vInUv1 : TEXCOORD2,
				out float4 vOutPos : POSITION,
				out float4 vOutColor : COLOR,
				out float2 vOutUv0 : TEXCOORD0,
				out float2 vOutUv1 : TEXCOORD1 )
{
	vOutPos = mul(float4(vInPos,1),mViewProjTranspose);
	vOutColor = vInDiffuse;
	vOutUv0 = vInUv1;
	
	//float3 vDir = {0,1,0};
	//float3 vNormal = normalize(mul(vInNormal, mViewTranspose));
	
	vOutUv1 = vInUv1;
	//vOutUv1.x = abs(dot(vDir,vNormal));
	//vOutUv1.y = vInPos.y;
};

vertexfragment fsh_finaldeath = compile_fragment vs_2_0 fFinalDeath();
