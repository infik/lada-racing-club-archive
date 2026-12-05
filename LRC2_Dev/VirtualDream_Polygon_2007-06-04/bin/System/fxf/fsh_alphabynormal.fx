float4x4 mViewTranspose;

void fAlphaByNormal(	in float4 vInNormal : r_Normal,
						in float4 vInDiffuse : r_Diffuse,
						out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse;
	float3 vDir = {0,0,-1};
	float3 vNormal = normalize(mul(vInNormal, mViewTranspose));
	vOutDiffuse.w = dot(vDir,vNormal);
	vOutDiffuse.w = vOutDiffuse.w * vOutDiffuse.w * vOutDiffuse.w;
}

vertexfragment fsh_alphabynormal = compile_fragment vs_2_0 fAlphaByNormal();
