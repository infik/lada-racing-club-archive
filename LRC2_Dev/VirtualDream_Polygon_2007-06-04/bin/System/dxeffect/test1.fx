shared texture tex0 : TEX0;
shared texture tex1 : TEX1;
shared texture tex2 : TEX2;
shared texture tex3 : TEX3;

technique test_technique
{
	pass p0
	{	
		//fillmode = wireframe;
		Texture[0] = <tex0>;	
	}
}