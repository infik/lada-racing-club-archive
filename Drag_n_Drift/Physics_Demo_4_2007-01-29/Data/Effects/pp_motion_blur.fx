/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Parameters
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
float SceneIntensity = 0.5;
float GlowIntensity = 0.5;
float HighlightThreshold = 0.9;
float Highlight_range  = 10;
float HighlightIntensity = 0.5;
float2 WindowSize : VIEWPORTPIXELSIZE;
float downsampleScale = 0.25;
float BlurWidth = 2.0;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Data Structures
/////////////////////////////////////////////////////////////////////////////////////////////////////////////

struct VS_OUTPUT
{
    float4 Position   : POSITION;
    float2 TexCoord0  : TEXCOORD0;
    float4 Color  : COLOR0;
    
};

/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Textures
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
texture SourceTexture : RENDERCOLORTARGET;
texture SceneTexture : RENDERCOLORTARGET;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Samolers
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
sampler SourceSampler = sampler_state 
{
    texture = <SourceTexture>;
    AddressU  = CLAMP;        
    AddressV  = CLAMP;
    AddressW  = CLAMP;
    MIPFILTER = NONE;
    MINFILTER = LINEAR;
    MAGFILTER = LINEAR;
};
sampler SceneSampler = sampler_state 
{
    texture = <SceneTexture>;
    AddressU  = CLAMP;        
    AddressV  = CLAMP;
    AddressW  = CLAMP;
    MIPFILTER = NONE;
    MINFILTER = LINEAR;
    MAGFILTER = LINEAR;
};

//RESULT
/////////////////////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////
//VERTEX SHADER
VS_OUTPUT VS_Quad(float4 Position : POSITION, 
                  float2 TexCoord : TEXCOORD0,float4 Color : COLOR0)
{
    VS_OUTPUT OUT;
    float2 texelSize = 1.0 / WindowSize;
    OUT.Position = Position;
    // don't want bilinear filtering on original scene:
    OUT.TexCoord0 = TexCoord + texelSize*0.5;
    OUT.Color = Color;
 
    return OUT;
}
///////////////////////////////////////////////////////////////
//PIXEL SHADER
half4 PS_Comp(VS_OUTPUT IN) : COLOR
{   
    half4 orig = tex2D(SourceSampler, IN.TexCoord0);
   
	orig.a = 0.7;
   
    return orig;
    
}  


///////////////////////////////////////////////////////////////
//TEHNIQUE BLOOM
technique BLOOM
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = true;
        SrcBlend = srcalpha;
        DestBlend = invsrcalpha;
        AlphaTestEnable = false;
                        
        LightEnable[0] = false;
        Lighting = false;
                
        // Set up texture stage 0
        Texture[0] = <SourceTexture>; // Use the texture parameter defined above
        ColorOp[0] = Modulate;
        ColorArg1[0] = Texture;
        ColorArg2[0] = Diffuse;
        AlphaOp[0] = Modulate;
        AlphaArg1[0] = Texture;
        AlphaArg2[0] = Diffuse;
        
        MinFilter[0] = Linear;
        MagFilter[0] = Linear;
        MipFilter[0] = none;

        
        VertexShader = compile vs_1_1 VS_Quad();
        //PixelShader  = compile ps_1_1 PS_Comp();
    }
}

