///////////////////////////////////////////////////////////////////////  
//  Billboard Shaders
//
//  *** INTERACTIVE DATA VISUALIZATION (IDV) CONFIDENTIAL AND PROPRIETARY INFORMATION ***
//
//  This software is supplied under the terms of a license agreement or
//  nondisclosure agreement with Interactive Data Visualization, Inc. and
//  may not be copied, disclosed, or exploited except in accordance with 
//  the terms of that agreement.
//
//      Copyright (c) 2003-2007 IDV, Inc.
//      All rights reserved in all media.
//
//      IDV, Inc.
//      Web: http://www.idvinc.com
//
//  *** Release Version 4.1 ***


///////////////////////////////////////////////////////////////////////  
//  Billboard-specific global variables

// vs
float4      g_v360TexCoords[NUM_360_IMAGES] REG(22); // each element defines the texcoords for a single billboard image - each element has:
                                                     //     x = s-coord (rightmost s-coord of billboard)
                                                     //     y = t-coord (topmost t-coord of billboard) 
                                                     //     z = s-axis width (leftmost s-coord = x - z)
                                                     //     w = t-axis height (bottommost t-coord = y - w)
float       g_fSpecialAzimuth;                       // camera azimuth, adjusted to speed billboard vs computations
float4x4    g_amBBNormals;                           // all billboards share the same normals since they all face the camera
float4x4    g_amBBBinormals;                         // all billboards share the same binormals since they all face the camera  
float4x4    g_amBBTangents;                          // all billboards share the same tangents since they all face the camera
float4x4    g_mBBUnitSquare =                        // unit billboard card that's turned towards the camera.  card is aligned on 
            {                                        // YZ plane and centered at (0.0f, 0.0f, 0.5f)
                float4(0.0f, 0.5f, 1.0f, 0.0f), 
                float4(0.0f, -0.5f, 1.0f, 0.0f), 
                float4(0.0f, -0.5f, 0.0f, 0.0f), 
                float4(0.0f, 0.5f, 0.0f, 0.0f) 
            };
float4x4    g_afTexCoordScales =                     // used to compress & optimize the g_v360TexCoord lookups (x = s scale, y = t scale)
            { 
                float4(0.0f, 0.0f, 0.0f, 0.0f), 
                float4(1.0f, 0.0f, 0.0f, 0.0f), 
                float4(1.0f, 1.0f, 0.0f, 0.0f), 
                float4(0.0f, 1.0f, 0.0f, 0.0f) 
            };

// ps
texture     g_tBillboardDiffuseMap;                  // composite billboard diffuse map
texture     g_tBillboardNormalMap;                   // composite billboard normal map
float       g_fBillboardLightAdjust REG(18);         // used to assist in accuracy of normal map lit bb's matching the 3D tree
#ifdef HORZ_BILLBOARDS
float       g_fBillboardFadeValue;                   // [0,1], 0 = transparent, 1 = opaque
#endif

const float c_fBBAlphaRef = (84.0f / 255.0f);

///////////////////////////////////////////////////////////////////////  
//  Billboard texture samplers

sampler2D samBillboardDiffuseMap : register(s0) = sampler_state
{
    Texture = <g_tBillboardDiffuseMap>;
#ifdef IDV_DIRECTX9
    // Trade-off choice here - no filter on the billboard textures makes the match the 3D alpha-tested leaf geometry better during 
    // LOD transition, but a linear/anisotropic filter makes for better billboards when standing alone (no transition context). 
    // Choose between better transitions or better looking billboards.
    MagFilter = SPEEDTREE_FILTER;
    MipFilter = SPEEDTREE_FILTER;
    MinFilter = SPEEDTREE_FILTER;

    SRGBTexture = true;
#endif
};

#ifdef BILLBOARD_NORMAL_MAPPING
sampler2D samBillboardNormalMap : register(s1) = sampler_state
{
    Texture = <g_tBillboardNormalMap>;
#ifdef IDV_DIRECTX9
    // Trade-off choice here - no filter on the billboard textures makes the match the 3D alpha-tested leaf geometry better during 
    // LOD transition, but a linear/anisotropic filter makes for better billboards when standing alone (no transition context). 
    // Choose between better transitions or better looking billboards.
    MagFilter = SPEEDTREE_FILTER;
    MipFilter = SPEEDTREE_FILTER;
    MinFilter = SPEEDTREE_FILTER;
#endif
};
#endif

///////////////////////////////////////////////////////////////////////  
struct SBillboardInput
{
    float4 vPosition      : POSITION;     // xyz = position, w = 1
    float2 vTexCoord0     : TEXCOORD0;    // x = corner + 4 * num images, y = texcoord offset
    float4 vTexCoord1     : TEXCOORD1;    // x =  width * scale, y = height * scale, z = tree azimuth, w = transition %
    float4 vTexCoord2     : TEXCOORD2;    // x = bright side adjustment, y = dark side adjustment, z = ambient scalar, w = fade value
};

///////////////////////////////////////////////////////////////////////  

struct SBillboardOutput_PosUV
{
    float4  vPosition         : POSITION;
    float4  vDiffuseTexCoords : TEXCOORD0;
};

SBillboardOutput_PosUV BillboardVS_PosUV(uniform bool first, SBillboardInput In)
{
    //global float4 g_v360TexCoords[NUM_360_IMAGES];
    
    // this will be fed to the billboard pixel shader
    SBillboardOutput_PosUV sOutput;
    
    // define attribute aliases for readability
    float fAzimuth = g_vCameraAngles.x;         // current camera azimuth
    float fPitch = g_vCameraAngles.y;           // current camera pitch
    int nCorner = int(In.vTexCoord0.x) % 4;                  // which card corner this vertex represents [0,3]
    int nNumImages = int(In.vTexCoord0.x) / 4;             // # of 360-degree images
    float c_fSliceDiameter = c_fTwoPi / float(nNumImages); // diameter = 360 / g_nNum360Images
    float c_fLodFade = In.vTexCoord2.w;         // computed on CPU - the amount the billboard as a whole is faded from 3D geometry
    float c_fTransitionPercentage = In.vTexCoord1.w;  // controls how thick or thin the 360-degree image transition is 
    int nTexCoordTableOffset = In.vTexCoord0.y;   // offset into g_v360TexCoords where this instance's texcoords begin

    // there are two azimuth values to consider:
    //    1) fAzimuth: the azimuth of the camera position
    //    2) fAdjustedAzimuth: the azimuth of the camera plus the orientation of the tree the billboard 
    //                         represents (used to determine which bb image to use and its alpha value)
    
    // modify the adjusted azimuth to appear in range [0,2*pi]
    float fAdjustedAzimuth = g_fSpecialAzimuth + In.vTexCoord1.z;
    if (fAdjustedAzimuth < 0.0f)
        fAdjustedAzimuth += c_fTwoPi;
    else if (fAdjustedAzimuth > c_fTwoPi)
        fAdjustedAzimuth -= c_fTwoPi;

    // pick the billboard image index and access the extract texcoords from the table

    int nIndex = int(fAdjustedAzimuth / c_fSliceDiameter + (first ? 1 : 0));
    if (nIndex > nNumImages - 1)
        nIndex = 0;

    // compute the alpha fade value
    float fAlpha = 0.0f;
#ifdef SUPPORT_360_BILLBOARDS
    if (first)
        fAlpha = 1.0f - Modulate_Float(fAdjustedAzimuth, c_fSliceDiameter) / c_fSliceDiameter;
    else
        fAlpha = (fAdjustedAzimuth - (nIndex * c_fSliceDiameter)) / c_fSliceDiameter;
#endif
    float fFadePoint = lerp(c_fClearAlpha, c_fOpaqueAlpha, c_fLodFade);

    // 4.0
    //fAlpha = lerp(fFadePoint, c_fClearAlpha, pow(fAlpha, 1.7));
    
    // 4.1 (helps reduce a too-faded look)
    fAlpha = max(fAlpha, c_fTransitionPercentage);
    fAlpha = lerp(fFadePoint, c_fClearAlpha, pow( (fAlpha - c_fTransitionPercentage) / (1.0f - c_fTransitionPercentage), 1.7f));
    
    // each billboard may be faded at a distinct value, but it isn't efficient to change
    // the alpha test value per billboard.  instead we adjust the alpha value of the 
    // billboards's outgoing color to achieve the same effect against a static alpha test 
    // value (c_gOpaqueAlpha).
    fAlpha = 1.0f - (fAlpha - c_fOpaqueAlpha) / c_fAlphaSpread;

    // multiply by the correct corner
#ifdef UPVECTOR_POS_Y
    float3 vecCorner = g_mBBUnitSquare[nCorner].xzy * In.vTexCoord1.xyx;
#else
    float3 vecCorner = g_mBBUnitSquare[nCorner].xyz * In.vTexCoord1.xxy;
#endif

    // apply rotation to scaled corner
#ifdef UPVECTOR_POS_Y
    vecCorner.xz = float2(dot(g_vCameraAzimuthTrig.ywz, vecCorner.xyz), dot(g_vCameraAzimuthTrig.xwy, vecCorner.xyz));
#else
    vecCorner.xy = float2(dot(g_vCameraAzimuthTrig.yxw, vecCorner.xyz), dot(g_vCameraAzimuthTrig.zyw, vecCorner.xyz));
#endif

    sOutput.vPosition = float4(In.vPosition.xyz + vecCorner, 1.0f);

    // determine texcoords based on corner position - while not a straighforward method for determining the texcoords
    // for a specific corner, this one provided a good compromise of speed and space
    float4 vTexCoords = g_v360TexCoords[nIndex + nTexCoordTableOffset];
    sOutput.vDiffuseTexCoords.x = vTexCoords.x - vTexCoords.z * g_afTexCoordScales[nCorner].x;
    sOutput.vDiffuseTexCoords.y = vTexCoords.y - vTexCoords.w * g_afTexCoordScales[nCorner].y;
    sOutput.vDiffuseTexCoords.z = fAlpha;
    sOutput.vDiffuseTexCoords.w = c_fBBAlphaRef;

    return sOutput;
}

///////////////////////////////////////////////////////////////////////  
//  SBillboardOutput structure

struct SBillboardOutput
{
    SBillboardOutput_PosUV _PosUV;

    float2  vNormalTexCoords  : TEXCOORD1;
#ifdef BILLBOARD_NORMAL_MAPPING
    float3  vNormal           : TEXCOORD2;
#endif

#ifdef USE_FOG
    float4  vLightAdjusts     : TEXCOORD3;
#else
    float3  vLightAdjusts     : TEXCOORD3; 
#endif
};


///////////////////////////////////////////////////////////////////////  
//  Billboard1VS
//
//  In order to ensure smooth LOD transitions, two billboards are rendered
//  per tree instance.  Each billboard represents a partially faded rendering
//  of the two closest billboard images for the current camera azimuth and
//  current tree instance rotation.
//
//  Separate shaders are necessary because since different equations are used
//  to pick the billboard index and fade values for the two bb's.

SBillboardOutput BillboardVS(uniform bool first, SBillboardInput In)
{
    int nCorner = int(In.vTexCoord0.x) % 4;                  // which card corner this vertex represents [0,3]

    SBillboardOutput sOutput;
    sOutput._PosUV = BillboardVS_PosUV(first, In);

    sOutput.vNormalTexCoords = sOutput._PosUV.vDiffuseTexCoords;
    
#ifdef BILLBOARD_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)

    // 0.5f + 0.5f * expr not used since texcoords aren't clamped to [0,1] range - this approach saves
    // several instructions
    sOutput.vNormal.x = dot(g_vLightDir.xyz, g_amBBTangents[nCorner].xyz);
    sOutput.vNormal.y = dot(g_vLightDir.xyz, g_amBBBinormals[nCorner].xyz);
    sOutput.vNormal.z = dot(g_vLightDir.xyz, g_amBBNormals[nCorner].xyz);
#endif
    
    // project to the screen
    sOutput._PosUV.vPosition = mul(g_mModelViewProj, sOutput._PosUV.vPosition);

    // pass through light adjustments
    sOutput.vLightAdjusts.xyz = In.vTexCoord2.xyz;
    
#ifdef USE_FOG      
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
    sOutput.vLightAdjusts.w = FogValue(sOutput._PosUV.vPosition.z);
#endif
    
    return sOutput;
}

#ifdef HORZ_BILLBOARDS
///////////////////////////////////////////////////////////////////////  
//  HorzBillboardVS

SBillboardOutput HorzBillboardVS(float4 vPosition      : POSITION,     // xyz = position, w = ground offset
                                 float4 vGeom          : TEXCOORD0,    // x = corner-x, y = corner-y, z = tree azimuth, w = lod fade
                                 float3 vMiscParams    : TEXCOORD1,    // x = scale, y = s texcoord, z = t texcoord
                                 float3 vLightAdjusts  : TEXCOORD2)    // x = bright side adjustment, y = dark side adjustment, z = ambient scale
{
    // this will be fed to the billboard pixel shader
    SBillboardOutput sOutput;
    
    // define attribute aliases for readability
    float c_fLodFade = vGeom.w;                 // computed on CPU - the amount the billboard as a whole is faded from 3D geometry
    float c_fTreeScale = vMiscParams.x;
    float c_fTreeAzimuth = vGeom.z;
#ifdef UPVECTOR_POS_Y
    float3 c_vNormal = float3(0.0f, 1.0f, 0.0f);
    float3 c_vTangent = float3(-1.0f, 0.0f, 0.0f);
    float3 c_vBinormal = float3(0.0f, 0.0f, 1.0f);
#else
    float3 c_vNormal = float3(0.0f, 0.0f, 1.0f);
    float3 c_vTangent = float3(1.0f, 0.0f, 0.0f);
    float3 c_vBinormal = float3(0.0f, 1.0f, 0.0f);
#endif

    // compute alpha fade/fizzle value
    float fFadePoint = lerp(c_fClearAlpha, c_fOpaqueAlpha, c_fLodFade);
    float fAlpha = lerp(fFadePoint, c_fClearAlpha, g_fBillboardFadeValue);
    
    // each billboard may be faded at a distinct value, but it isn't efficient to change
    // the alpha test value per billboard.  instead we adjust the alpha value of the 
    // billboards's outgoing color to achieve the same effect against a static alpha test 
    // value (c_gOpaqueAlpha).
    fAlpha = 1.0f - (fAlpha - c_fOpaqueAlpha) / c_fAlphaSpread;
    
#ifdef BILLBOARD_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)
    sOutput.vNormal.x = dot(g_vLightDir.xyz, c_vTangent);
    sOutput.vNormal.y = dot(g_vLightDir.xyz, c_vNormal);
    sOutput.vNormal.z = dot(g_vLightDir.xyz, c_vBinormal);
    sOutput.vNormal.w = fAlpha;
#else
    sOutput.fNormal = fAlpha;
#endif

    // pass on texcoords
    sOutput.vDiffuseTexCoords = vMiscParams.yz;
    sOutput.vNormalTexCoords = vMiscParams.yz;
    
    // scale and rotate the corner
#ifdef UPVECTOR_POS_Y
    float3 vCorner = float3(vGeom.x, vPosition.w, vGeom.y) * c_fTreeScale;
    vCorner.xz = Rotate_yAxis(c_fTreeAzimuth, vCorner);
#else
    float3 vCorner = float3(vGeom.xy, vPosition.w) * c_fTreeScale;
    vCorner.xy = Rotate_zAxis(c_fTreeAzimuth, vCorner);
#endif
    
    // translate corner piece to base tree position
    vPosition.xyz += vCorner;
    
    // project to the screen
    vPosition.w = 1.0f;
    sOutput.vPosition = mul(g_mModelViewProj, vPosition);

    // pass through light adjustments
    sOutput.vLightAdjusts.xyz = vLightAdjusts.xyz;

#ifdef USE_FOG      
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
    sOutput.vLightAdjusts.w = FogValue(sOutput.vPosition.z);
#endif
   
    return sOutput;
}
#endif


///////////////////////////////////////////////////////////////////////  
//  BillboardPS
//
//  Billboard geometry pixel shader
//
//  Not having BILLBOARD_NORMAL_MAPPING #define'd makes for a much shorter
//  pixel shader - one that should be used on lower compile targets

float4 BillboardPS_AlphaTest(SBillboardOutput_PosUV In)
{
    // look up the diffuse map layer
    float4 res = tex2D(samBillboardDiffuseMap, In.vDiffuseTexCoords.xy);
    res.a *= In.vDiffuseTexCoords.z;
    clip(res.a - In.vDiffuseTexCoords.w);
    return res;
}


float4 BillboardPS(uniform bool dyn_shadow, SBillboardOutput In) : COLOR
{
    float4 vColor = BillboardPS_AlphaTest(In._PosUV);

#ifdef BILLBOARD_NORMAL_MAPPING
    // look up the diffuse and normal-map layers
    float4 texNormal = tex2D(samBillboardNormalMap, In.vNormalTexCoords.xy);

    // compute the ambient value
    const float4 vecNoiseOffset = { -0.32f, -0.32f, -0.32f, 0.0f };
    float4 vecAmbient = (texNormal.aaaa + vecNoiseOffset) * In.vLightAdjusts.z;
    
    // since the normal map normal values (normally ranged [-1,1]) are store
    // as a color value (ranged [0,1]), they must be uncompressed.  a dot product 
    // is used to compute the diffuse lighting contribution.
    const float3 vecHalves = { 0.5f, 0.5f, 0.5f };
    float fDot = saturate(dot(texNormal.rgb - vecHalves, In.vNormal.rgb)) * 2.0f;

    // lighting adjustment to use SpeedTreeCAD parameters to help make the bb
    // match the 3D geometry
    float fLightAdjust = lerp(In.vLightAdjusts.x, In.vLightAdjusts.y, g_fBillboardLightAdjust);
    //float4 vColor = (fDot * texDiffuse * fLightAdjust) + vecAmbient;
    vColor.xyz *= (fDot * fLightAdjust * g_vLightDiffuse + vecAmbient * g_vLightAmbient);


#endif // BILLBOARD_NORMAL_MAPPING

#ifdef USE_FOG
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
    vColor.xyz = lerp(g_vFogColor.xyz, vColor.xyz, In.vLightAdjusts.w);
#endif
    return vColor;
}


///////////////////////////////////////////////////////////////////////  
//  Techniques

technique Billboards1
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS(true);
        PS_COMPILE_COMMAND BillboardPS(true);

        CullMode = NONE;
    }
}
technique Billboards1_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS(true);
        PS_COMPILE_COMMAND BillboardPS(false);

        CullMode = NONE;
    }
}

technique Billboards2
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS(false);
        PS_COMPILE_COMMAND BillboardPS(true);

        CullMode = NONE;
    }
}
technique Billboards2_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS(false);
        PS_COMPILE_COMMAND BillboardPS(false);

        CullMode = NONE;
    }
}

#ifdef HORZ_BILLBOARDS
technique HorzBillboards
{
    pass P0
    {          
        VS_COMPILE_COMMAND HorzBillboardVS();
        PS_COMPILE_COMMAND BillboardPS(true);

        CullMode = NONE;
    }
}
technique HorzBillboards_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND HorzBillboardVS();
        PS_COMPILE_COMMAND BillboardPS(false);

        CullMode = NONE;
    }
}
#endif

///////////////////////////////////////////////////////////////////////  
// Deferred & Shadow
///////////////////////////////////////////////////////////////////////  

struct SBillboardOutput_Deferred
{
    SBillboardOutput_PosUV _PosUV;
    SOutput_Deferred _Deferred;
};

struct SBillboardOutput_Shadow
{
    SBillboardOutput_PosUV _PosUV;
};

SBillboardOutput_Deferred BillboardVS_Deferred(uniform bool first, SBillboardInput In)
{
    SBillboardOutput_Deferred sOutput;
    sOutput._PosUV = BillboardVS_PosUV(first, In);
    sOutput._Deferred = VS_Deferred(sOutput._PosUV.vPosition);
    return sOutput;
};

SBillboardOutput_Shadow BillboardVS_Shadow(uniform bool first, SBillboardInput In)
{
    SBillboardOutput_Shadow sOutput;
    sOutput._PosUV = BillboardVS_PosUV(first, In);
    VS_Shadow(sOutput._PosUV.vPosition);
    return sOutput;
}

void BillboardPS_Deferred(SBillboardOutput_Deferred In, out float4 outColor0 : COLOR0, out float4 outColor1 : COLOR1, out float4 outColor2 : COLOR2)
{
    BillboardPS_AlphaTest(In._PosUV);
    PS_Deferred(In._Deferred, outColor0, outColor1, outColor2);
}

float4 BillboardPS_Shadow(SBillboardOutput_Shadow In) : COLOR
{
    BillboardPS_AlphaTest(In._PosUV);
    return PS_Shadow();
}


technique Billboards1_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS_Deferred(true);
        PS_COMPILE_COMMAND BillboardPS_Deferred();

        CullMode = NONE;
    }
}
technique Billboards1_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS_Shadow(true);
        PS_COMPILE_COMMAND BillboardPS_Shadow();

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}

technique Billboards2_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS_Deferred(false);
        PS_COMPILE_COMMAND BillboardPS_Deferred();

        CullMode = NONE;
    }
}
technique Billboards2_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND BillboardVS_Shadow(false);
        PS_COMPILE_COMMAND BillboardPS_Shadow();

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}

#ifdef HORZ_BILLBOARDS
technique HorzBillboards_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND HorzBillboardVS_Deferred();
        PS_COMPILE_COMMAND BillboardPS_Deferred();

        CullMode = NONE;
    }
}
technique HorzBillboards_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND HorzBillboardVS_Shadow();
        PS_COMPILE_COMMAND BillboardPS_Shadow();

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}
#endif
