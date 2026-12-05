#include	"lib/color_systems.fxh"
#include	"lib/common.fxh"
//--------------------------------------------------------------------------------------
float3		A, B, C, D, E, term;

float3	skycolor(const float3 sun_dir, const float3 target_dir,
			  const float3 A, const float3 B, const float3 C, const float3 D, const float3 E, const float3 term)
{
  float cos_theta = abs(target_dir.y);
  float cos_gamma = dot(sun_dir, target_dir);
  float gamma = acos(cos_gamma);

  float3 xyY = term * (float3(1.0.xxx) + A*exp(B/cos_theta)) * (float3(1.0.xxx) + C*exp(D*gamma) + E*cos_gamma*cos_gamma); 
  xyY.z = max(xyY.z, 0.0);
  return XYZ_to_RGB(xyY_to_XYZ(xyY));
}

//#define	PIX_SHADER_WORK

#ifdef	PIX_SHADER_WORK
void vs_main(in float4 Position : POSITION, 
			 out float4 oPosition : POSITION,
			 out float3 oPixDir : TEXCOORD2)
{
	oPosition = mul(WorldViewProjection(), Position);
	oPixDir = Position.xyz;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in float4 Position : POSITION, 
			  in float3 PixDir : TEXCOORD2,
			  out float4 vColor : COLOR )
{
	vColor = float4(skycolor(vSunDirection, normalize(PixDir), A, B, C, D, E, term), 1.0f);
}
#else
void vs_main(in float4 Position : POSITION, 
			 out float4 oPosition : POSITION,
			 out float4 oColor : COLOR)
{
	oPosition = mul(WorldViewProjection(), Position);
	oColor = float4(skycolor(vSunDirection, Position.xyz, A, B, C, D, E, term), 1.0f);
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main( in float4 Color : COLOR0,
			  out float4 vColor : COLOR )
{
	vColor = Color;	
}

#endif


technique std
{
	pass p0
	{
		VertexShader = compile vs_2_0 vs_main();
		PixelShader = compile ps_2_0 ps_main();
		ZWriteEnable = false;
		AlphaTestEnable = false;
		FillMode = Solid;
		CullMode = NONE;
	}
}

