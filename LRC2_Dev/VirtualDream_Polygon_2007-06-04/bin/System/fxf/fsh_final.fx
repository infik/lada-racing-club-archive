// final fragment
// .dat

float4x4 mViewProjTranspose;


void fFinal(	in float3 vInPos : r_Pos,
				in float4 vInDiffuse : r_Diffuse,
				out float4 vOutPos : POSITION,
				out float4 vOutColor : COLOR
				 )
{
	vOutPos = mul(float4(vInPos,1),mViewProjTranspose);
	vOutColor = vInDiffuse;
};

vertexfragment fsh_final = compile_fragment vs_2_0 fFinal();
