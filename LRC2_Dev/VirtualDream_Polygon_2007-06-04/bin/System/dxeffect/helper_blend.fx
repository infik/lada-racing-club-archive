#include "lib\diffuse.fx"

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
	pass p0
	{
		VertexShader     = compile vs_2_0 vs_main(false);
		PixelShader      = compile ps_2_0 ps_main(false, true, float4(1.0, 1.0, 1.0, 0.5));
		ZWriteEnable     = false;
		AlphaTestEnable  = false;
		AlphaBlendEnable = true;
		BlendOp			 = ADD;
		SrcBlend		 = SRCALPHA;
		DestBlend		 = INVSRCALPHA;
		CullMode		 = NONE;
	}
}