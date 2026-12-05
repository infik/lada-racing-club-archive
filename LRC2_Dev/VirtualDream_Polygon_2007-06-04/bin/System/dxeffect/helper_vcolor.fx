#include "lib\diffuse.fx"

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main(false);
		PixelShader      = compile ps_2_0 ps_main(false);
		ZWriteEnable     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = false;
		CullMode		 = NONE;
	}
}