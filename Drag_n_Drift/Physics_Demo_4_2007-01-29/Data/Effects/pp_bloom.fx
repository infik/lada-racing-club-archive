/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Parameters
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
float SceneIntensity = 0.65;
float4 SubScene = float4(0.1,0.1,0.15,0); 
float4 AddScene = float4(0.15,0.15,0.1,0); 
float4 GlowIntensity = float4(0.35,0.35,0.25,1);
float HighlightThreshold = 0.9;
float4 HighlightIntensity = float4(0.2,0.2,0.15,1);
float   Highlight_range  = 10;

float2 WindowSize : VIEWPORTPIXELSIZE;
float downsampleScale = 0.25;
float BlurWidth = 2;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//BLOOM EFFECT
//
//Data Structures
/////////////////////////////////////////////////////////////////////////////////////////////////////////////
struct VS_OUTPUT_DOWNSAMPLE
{
    float4 Position   : POSITION;
    float2 TexCoord[4]: TEXCOORD0;
};
struct VS_OUTPUT_BLUR
{
    float4 Position   : POSITION;
    float2 TexCoord[4]: TEXCOORD0;
};
struct VS_OUTPUT
{
    float4 Position   : POSITION;
    float2 TexCoord0  : TEXCOORD0;
    float2 TexCoord1  : TEXCOORD1;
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


/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//PART 1
//
//DownSamoler
/////////////////////////////////////////////////////////////////////////////////////////////////////////////


///////////////////////////////////////////////////////////////
//VERTEX SHADER
VS_OUTPUT_DOWNSAMPLE VS_Downsample(float4 Position : POSITION,
                                   float2 TexCoord : TEXCOORD0)
{
    VS_OUTPUT_DOWNSAMPLE OUT;
    float2 texelSize = downsampleScale / WindowSize;
    float2 s = TexCoord;
    OUT.Position = Position;
    OUT.TexCoord[0] = s;
    OUT.TexCoord[1] = s + float2(2, 0)*texelSize;
    OUT.TexCoord[2] = s + float2(2, 2)*texelSize;
    OUT.TexCoord[3] = s + float2(0, 2)*texelSize;    
    return OUT;
}
///////////////////////////////////////////////////////////////
//PIXEL SHADER
half luminance(half3 c)
{
    return dot( c, float3(0.3, 0.59, 0.11) );
}
half highlights(half3 c)
{
    return ( (luminance(c.rgb)-HighlightThreshold));
    //half lum = luminance(c.rgb);
    //return (lum > HighlightThreshold ? lum:0);
}
half4 PS_Downsample(VS_OUTPUT_DOWNSAMPLE IN) : COLOR
{
    half4 c;

    // box filter
    c =  tex2D(SourceSampler, IN.TexCoord[0]) * 0.25;
    c += tex2D(SourceSampler, IN.TexCoord[1]) * 0.25;
    c += tex2D(SourceSampler, IN.TexCoord[2]) * 0.25;
    c += tex2D(SourceSampler, IN.TexCoord[3]) * 0.25;
    
   
    // store hilights in alpha
    c.a = highlights(c.rgb);
    

    return c;
}
///////////////////////////////////////////////////////////////
//TEHNIQUE
technique DownSampler_Tehnique // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Downsample();
        PixelShader  = compile ps_1_1 PS_Downsample();
    }
}


/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//PART 2
//
//Blur
/////////////////////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////
//VERTEX SHADER
VS_OUTPUT_BLUR VS_Blur(float4 Position : POSITION, 
                       float2 TexCoord : TEXCOORD0,
                       uniform float2 direction
                       )
{
    VS_OUTPUT_BLUR OUT = (VS_OUTPUT_BLUR)0;
    OUT.Position = Position;
    float2 texelSize = BlurWidth / WindowSize;
    float2 s = TexCoord - texelSize*(4-1)*0.5*direction;
    for(int i=0; i<4; i++) 
    {
        OUT.TexCoord[i] = s + texelSize*i*direction;
    }
    return OUT;
}
///////////////////////////////////////////////////////////////
//PIXEL SHADER
const half weights4[4] = {
    0.1,
    0.25,
    0.4,
    0.25,
   
};    
half4 PS_Blur(VS_OUTPUT_BLUR IN) : COLOR
{
    half4 c = 0;
    // this loop will be unrolled by compiler
    for(int i=0; i<4; i++) 
    {
        c += tex2D(SourceSampler, IN.TexCoord[i]) * weights4[i];
       }
    return c;
} 
///////////////////////////////////////////////////////////////
//TEHNIQUE BLUR H
technique Blur_H_Tehnique // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Blur(float2(1, 0));
        PixelShader  = compile ps_1_1 PS_Blur();
    }
}
technique Blur_H_Tehnique2 // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Blur(float2(2, 0));
        PixelShader  = compile ps_1_1 PS_Blur();
    }
}
///////////////////////////////////////////////////////////////
//TEHNIQUE BLUR V
technique Blur_V_Tehnique // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Blur(float2(0, 1));
        PixelShader  = compile ps_1_1 PS_Blur();
    }
}
technique Blur_V_Tehnique2 // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Blur(float2(0, 2));
        PixelShader  = compile ps_1_1 PS_Blur();
    }
}


/////////////////////////////////////////////////////////////////////////////////////////////////////////////
//PART 3
//
//RESULT
/////////////////////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////
//VERTEX SHADER
VS_OUTPUT VS_Quad(float4 Position : POSITION, 
                  float2 TexCoord : TEXCOORD0)
{
    VS_OUTPUT OUT;
    float2 texelSize = 1.0 / WindowSize;
    OUT.Position = Position;
    // don't want bilinear filtering on original scene:
    OUT.TexCoord0 = TexCoord + texelSize*0.5;
    OUT.TexCoord1 = TexCoord + texelSize*0.5/downsampleScale;
    return OUT;
}
///////////////////////////////////////////////////////////////
//PIXEL SHADER
half4 PS_Comp(VS_OUTPUT IN) : COLOR
{   
    half4 orig = tex2D(SceneSampler, IN.TexCoord0);
    half4 blur = tex2D(SourceSampler, IN.TexCoord1);
    half4 new_orig = orig*(orig-SubScene)*2;
    half4 new_blur = blur*(blur-SubScene)*2;
    new_orig = min(orig,new_orig);
    new_blur = min(blur,new_blur);
    half4 res = SceneIntensity*(new_orig) + GlowIntensity*blur + HighlightIntensity*blur.a;
    return res;//res*0.6 +res*res*0.7;
    
    //return SceneIntensity*orig + (blur.a*GlowIntensity)*blur;
       
    
}  


///////////////////////////////////////////////////////////////
//TEHNIQUE BLOOM
technique BLOOM // Horizontal blur
{
    pass P1
    {
        cullmode = none;
        ZEnable = false;
        ZWriteEnable = false;        
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        
        VertexShader = compile vs_1_1 VS_Quad();
        PixelShader  = compile ps_2_0 PS_Comp();
    }
}

