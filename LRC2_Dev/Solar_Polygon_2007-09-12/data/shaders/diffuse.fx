#include    "lib/common.fxh"
#include    "lib/lighting.fxh"

//--------------------------------------------------------------------------------------
// Vertex Shader input/output structures
//--------------------------------------------------------------------------------------
struct  VS_INPUT
{
    float4  Position    : POSITION;
    float3  Normal      : NORMAL;
    float2  TextureUV   : TEXCOORD0;    
    float4  VertexColor : COLOR;
};

struct  VS_OUTPUT
{
    float4  Position : POSITION0;
    float3  Normal   : TEXCOORD2;
    float2  TextureUV: TEXCOORD0;
    float4  Color    : COLOR0;
};

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
VS_OUTPUT vs_main(VS_INPUT input)
{
    VS_OUTPUT   output;
    output.Position = mul(WorldViewProjection(), input.Position);
    output.Normal   = mul(WorldIT, input.Normal);
    output.TextureUV= input.TextureUV;
    output.Color    = input.VertexColor * ObjectColor;
    
    return  output;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
void ps_main(in VS_OUTPUT input, out float4 pColor : COLOR)
{
    float4  baseColor = float4(DiffuseLight(vSunDirection, vSunColor, input.Normal) +
                               AmbientLight(vSunColor), 1.0f);
    baseColor *= tex2D(sampDiffuse, input.TextureUV);
    pColor = baseColor;
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique std
{
    pass p0
    {
        VertexShader     = compile vs_2_0 vs_main();
        PixelShader      = compile ps_2_0 ps_main();
        ZWriteEnable     = true;
        ZEnable          = true;
        AlphaTestEnable  = false;
        AlphaBlendEnable = false;
        FillMode         = Solid;
        CullMode         = CW;
    }
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha_test
{
    pass p0
    {
        VertexShader     = compile vs_2_0 vs_main();
        PixelShader      = compile ps_2_0 ps_main();
        ZWriteEnable     = true;
        ZEnable          = true;
        AlphaTestEnable  = true;
        AlphaFunc    = Greater;
        AlphaRef     = 0.1f;
        AlphaBlendEnable = false;
        FillMode     = Solid;
        CullMode     = NONE;
    }
}

//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------
technique alpha_blend
{
    pass p0
    {
        VertexShader     = compile vs_2_0 vs_main();
        PixelShader      = compile ps_2_0 ps_main();
        ZWriteEnable     = true;
        ZEnable      = true;
        AlphaTestEnable  = false;
        AlphaBlendEnable = true;
        FillMode     = Solid;
        CullMode     = NONE;
    }
}