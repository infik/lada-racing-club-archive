float4 vTransparent;

void fAlphaTransparent(	in float4 vInDiffuse : r_Diffuse,
						out float4 vOutDiffuse : r_Diffuse )
{
	vOutDiffuse = vInDiffuse;
	if(vTransparent.x!=0)
	{
		vOutDiffuse.w = 1-vTransparent.x;
	}
}

vertexfragment fsh_alphatransparent = compile_fragment vs_2_0 fAlphaTransparent();
