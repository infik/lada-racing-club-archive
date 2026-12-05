#include "lib\skin.fx"

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main();
		PixelShader      = compile ps_2_0 ps_main();
		ZWriteEnable     = true;
		AlphaTestEnable  = false;
		AlphaBlendEnable = true;
		CullMode	 = CW;
	}
}
