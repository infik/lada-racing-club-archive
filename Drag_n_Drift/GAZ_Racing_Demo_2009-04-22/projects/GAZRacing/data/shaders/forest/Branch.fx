///////////////////////////////////////////////////////////////////////  
//  Branch Shaders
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
//  Branch-specific global variables

// vs (none)

// ps
texture     g_tBranchDiffuseMap;            // bark image, .rgb = diffuse color, .a = alpha noise map
texture     g_tBranchNormalMap;             // bark normal map, .rgb = xyz normals, .a = unused
#ifdef BRANCH_DETAIL_LAYER
texture     g_tBranchDetailMap;             // bark detail image, .rgb = color, .a = amount of detail to use
#endif


///////////////////////////////////////////////////////////////////////  
//  Texture samplers
//
//  These are specific to the branch pixel shader.  The self-shadow layer
//  is assumed to be bound to s1.

sampler2D samBranchDiffuseMap : register(s0) = sampler_state
{
    Texture = <g_tBranchDiffuseMap>;
#ifdef IDV_DIRECTX9
    MagFilter = SPEEDTREE_FILTER;
    MipFilter = SPEEDTREE_FILTER;
    MinFilter = SPEEDTREE_FILTER;

    SRGBTexture = true;
#endif
};

sampler2D samBranchNormalMap : register(s1) = sampler_state
{
    Texture = <g_tBranchNormalMap>;
#ifdef IDV_DIRECTX9
    MagFilter = SPEEDTREE_FILTER;
    MipFilter = SPEEDTREE_FILTER;
    MinFilter = SPEEDTREE_FILTER;
#endif
};

#ifdef BRANCH_DETAIL_LAYER
sampler2D samBranchDetailMap : register(s3) = sampler_state
{
    Texture = <g_tBranchDetailMap>;
#ifdef IDV_DIRECTX9
    MagFilter = Linear;
    MipFilter = Linear;
    MinFilter = Linear;

    SRGBTexture = true;
#endif
};
#endif


///////////////////////////////////////////////////////////////////////  
//  Branch VS Ouput, PS Input
//
//  Cannot use more than four texture layers in order to compile down to ps_1_1

struct SBranchInput
{
    float4  vPosition   : POSITION;     // xyz = coords, w =  lod fade hint
    float2  vDiffuseUV  : TEXCOORD0;    // xy = diffuse texcoords
    float2  vWindParams : TEXCOORD1;
    float4  vNormal     : NORMAL;       // xyz = normal, w = normal-map texcoords U
    float4  vTangent    : TANGENT;      // xyz = tangent, w = normal-map texcoords V

    float4  TreePosAndScale  : BLENDWEIGHT0;
    float4  TreeRotationTrig : BLENDWEIGHT1;
    float4  WindMatrixOffset : BLENDWEIGHT2;
    float2  LodAndAlphaRef   : BLENDWEIGHT3;
};

struct SBranchOutput_PosUV
{
    float4  vPosition         : POSITION;
    float4  vDiffuseTexCoords : TEXCOORD0;
};

SBranchOutput_PosUV BranchVS_PosUV(SBranchInput In)
{
    // this will be fed to the branch pixel shader
    SBranchOutput_PosUV sOutput;

    float4 vPosition = float4(In.vPosition.xyz, 1);
    
    // scale the geometry (each tree instance can be uniquely scaled)
    vPosition.xyz *= In.TreePosAndScale.w;

    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vPosition.xz = float2(dot(In.TreeRotationTrig.ywz, vPosition.xyz), dot(In.TreeRotationTrig.xwy, vPosition.xyz));
#else
    vPosition.xy = float2(dot(In.TreeRotationTrig.yxw, vPosition.xyz), dot(In.TreeRotationTrig.zyw, vPosition.xyz));
#endif
        
    // compute new position from wind effect - improved lighting accuracy may be achieved by also transforming 
    // the normal, binormal, and tangent by the wind matrix, but this was judged too expensive for the minimal 
    // effect it achieved.
    vPosition.xyz = WindEffect3(vPosition.xyz, In.vWindParams, In.WindMatrixOffset);
    
    // translate tree into position (must be done after the rotation)
    vPosition.xyz += In.TreePosAndScale.xyz;

    sOutput.vPosition = vPosition;

    // pass through other texcoords exactly as they were received
    sOutput.vDiffuseTexCoords.xy = In.vDiffuseUV.xy;

#ifdef INTERMEDIATE_FRONDBRANCH_FADING
    // compute some fade value (0.0 = transparent, 1.0 = opaque)
    float fLodFadeHint = In.vPosition.w;
    sOutput.vDiffuseTexCoords.z = ComputeFadeValue2(fLodFadeHint, In.LodAndAlphaRef.x, g_fBranchFadeDistance);
#else
    sOutput.vDiffuseTexCoords.z = 1.0f;
#endif
    sOutput.vDiffuseTexCoords.w = In.LodAndAlphaRef.y;

    return sOutput;
}

///////////////////////////////////////////////////////////////////////  


struct SBranchOutput
{
    SBranchOutput_PosUV _PosUV;

#ifdef BRANCH_NORMAL_MAPPING
    float2  vNormalTexCoords      : TEXCOORD2;
    float4  vNormal               : TEXCOORD4;
#else
    float4  vNormal               : COLOR;
#endif
#ifdef BRANCH_DETAIL_LAYER
    float2  vDetailTexCoords      : TEXCOORD3;
#endif
    float4  vScreenPos            : TEXCOORD5;
};


///////////////////////////////////////////////////////////////////////  
//  BranchVS
//
//  Branch geometry vertex shader

SBranchOutput BranchVS(SBranchInput In)
{
    // this will be fed to the branch pixel shader
    SBranchOutput sOutput;
    sOutput._PosUV = BranchVS_PosUV(In);
    float4 vPosition = sOutput._PosUV.vPosition;

    float3 vNormal = In.vNormal.xyz;
    
    // define attribute aliases for readability
    //float2 vDetailTexCoords = float2(In.vTexCoords2.xy);
    float2 vNormalTexCoords = float2(In.vNormal.w, In.vTangent.w);
    float3 vTangent = float3(In.vTangent.xyz);


    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vNormal.xz = float2(dot(In.TreeRotationTrig.ywz, vNormal.xyz), dot(In.TreeRotationTrig.xwy, vNormal.xyz));
#else
    vNormal.xy = float2(dot(In.TreeRotationTrig.yxw, vNormal.xyz), dot(In.TreeRotationTrig.zyw, vNormal.xyz));
#endif
        
#ifdef BRANCH_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)
    
    // rotate the tangent by this instance's rotation and derive the binormal from the normal & tangent 
    // in order to keep vertex attribute count lower
#ifdef UPVECTOR_POS_Y
    vTangent.xz = float2(dot(In.TreeRotationTrig.ywz, vTangent.xyz), dot(In.TreeRotationTrig.xwy, vTangent.xyz));
#else
    vTangent.xy = float2(dot(In.TreeRotationTrig.yxw, vTangent.xyz), dot(In.TreeRotationTrig.zyw, vTangent.xyz));
#endif
    float3 vBinormal = cross(vNormal.xyz, vTangent);
    
    // 0.5f + 0.5f * expr not used since texcoords aren't clamped to [0,1] range - this approach saves
    // several instructions
    sOutput.vNormal.x = dot(g_vLightDir.xyz, vTangent.xyz);
    sOutput.vNormal.y = dot(g_vLightDir.xyz, vBinormal.xyz);
    sOutput.vNormal.z = dot(g_vLightDir.xyz, vNormal.xyz);
#else
    // simple per-vertex lighting (nearly a dozen instructions are still generated, so normal-mapping is about
    // the same expense as far as the vertex shader goes)
    sOutput.vNormal.rgb = LightDiffuse(vPosition.xyz, vNormal.xyz, g_vLightDir.xyz, g_vLightDiffuse.xyz, g_vMaterialDiffuse.xyz);
#endif
    
    
#ifdef BRANCH_NORMAL_MAPPING
    sOutput.vNormalTexCoords.xy = vNormalTexCoords;
#endif
#ifdef BRANCH_DETAIL_LAYER
    sOutput.vDetailTexCoords.xy = vDetailTexCoords;
#endif
    
    // project position to the screen
    sOutput._PosUV.vPosition = vPosition = mul(g_mModelViewProj, float4(vPosition.xyz, 1.0f));

#ifdef USE_FOG 
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
    sOutput.vNormal.w = FogValue(vPosition.z);
#else
    sOutput.vNormal.w = 1.0f;
#endif

    sOutput.vScreenPos = VS_ScreenPos(vPosition);
    return sOutput;
}


///////////////////////////////////////////////////////////////////////  
//  BranchPS
//
//  Branch geometry pixel shader.  This shader can process up to four texture layers:
//      - diffuse bark map
//      - normal map
//      - detail map (lerped against the diffuse map using detail's alpha layer)
//      - self-shadow map (greyscale composite map generated via SpeedTreeCAD)

float4 BranchPS_AlphaTest(SBranchOutput_PosUV In)
{
    // look up the diffuse map layer
    float4 res = tex2D(samBranchDiffuseMap, In.vDiffuseTexCoords.xy);
#ifdef INTERMEDIATE_FRONDBRANCH_FADING
    float fFade = In.vDiffuseTexCoords.z;
    res.a *= fFade;
#endif
    clip(res.a - In.vDiffuseTexCoords.w);
    return res;
}


float4 BranchPS(uniform bool dyn_shadow, SBranchOutput In) : COLOR
{
    // look up the diffuse map layer
    float4 texDiffuse = BranchPS_AlphaTest(In._PosUV);
    
#ifdef BRANCH_NORMAL_MAPPING
    // since the normal map normal values (normally ranged [-1,1]) are stored
    // as a color value (ranged [0,1]), they must be uncompressed.  a dot product 
    // is used to compute the diffuse lighting contribution.
    float4 texNormal = tex2D(samBranchNormalMap, In.vNormalTexCoords);
    const float3 vHalves = { 0.5f, 0.5f, 0.5f };
    float fDot = saturate(dot(2.0f * (texNormal.rgb - vHalves), In.vNormal.rgb));
#endif

#ifdef BRANCH_DETAIL_LAYER
    // if branch detail layer is active, look it up and lerp between it
    // and the base layer.  this allows for a smooth transition between diffuse
    // and detail layers if the detail layer's alpha map is done correctly
    // (the diffuse map's alpha layer doesn't figure into it)
    float4 texDetail = tex2D(samBranchDetailMap, In.vDetailTexCoords);
    texDiffuse.rgb = lerp(texDiffuse.rgb, texDetail.rgb, texDetail.a);
#endif
    
    // compute the ambient contribution (pulled from the diffuse map)
    float3 vAmbient = texDiffuse.xyz * g_vLightAmbient.xyz * g_vMaterialAmbient.xyz;
    
    // compute the diffuse contribution, using normal mapping or standard vertex-based lighting
#ifdef BRANCH_NORMAL_MAPPING
    float3 vColor3 = texDiffuse.rgb * fDot * g_fDiffuseScale * g_vLightDiffuse.rgb;
#else
    float3 vColor3 = texDiffuse.rgb * In.vNormal.rgb * g_fDiffuseScale;
#endif

    if (dyn_shadow) vColor3 *= PS_ScreenShadow(In.vScreenPos);

    // compute the full lighting value
    float4 vColor = float4(vColor3 + vAmbient, texDiffuse.a);
    
#ifdef USE_FOG
    // if fog is active, interpolate between the unfogged color and the fog color
    // based on vertex shader fog value
    vColor.xyz = lerp(g_vFogColor, vColor, In.vNormal.w).xyz;
#endif
    
    return vColor;
}


///////////////////////////////////////////////////////////////////////  
//  Techniques

technique Branches
{
    pass P0
    {          
        VS_COMPILE_COMMAND BranchVS();
        PS_COMPILE_COMMAND BranchPS(true);

        CullMode = CCW;
    }
}

technique Branches_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND BranchVS();
        PS_COMPILE_COMMAND BranchPS(false);

        CullMode = CCW;
    }
}

///////////////////////////////////////////////////////////////////////  
// Deferred & Shadow
///////////////////////////////////////////////////////////////////////  

struct SBranchOutput_Deferred
{
    SBranchOutput_PosUV _PosUV;
    SOutput_Deferred _Deferred;
};

struct SBranchOutput_Shadow
{
    SBranchOutput_PosUV _PosUV;
};

SBranchOutput_Deferred BranchVS_Deferred(SBranchInput In)
{
    SBranchOutput_Deferred sOutput;
    sOutput._PosUV = BranchVS_PosUV(In);
    sOutput._Deferred = VS_Deferred(sOutput._PosUV.vPosition);
    return sOutput;
};

SBranchOutput_Shadow BranchVS_Shadow(SBranchInput In)
{
    SBranchOutput_Shadow sOutput;
    sOutput._PosUV = BranchVS_PosUV(In);
    VS_Shadow(sOutput._PosUV.vPosition);
    return sOutput;
}

void BranchPS_Deferred(SBranchOutput_Deferred In, out float4 outColor0 : COLOR0, out float4 outColor1 : COLOR1, out float4 outColor2 : COLOR2)
{
    BranchPS_AlphaTest(In._PosUV);
    PS_Deferred(In._Deferred, outColor0, outColor1, outColor2);
}

float4 BranchPS_Shadow(SBranchOutput_Shadow In) : COLOR
{
    BranchPS_AlphaTest(In._PosUV);
    return PS_Shadow();
}

technique Branches_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND BranchVS_Deferred( );
        PS_COMPILE_COMMAND BranchPS_Deferred( );

        CullMode = CCW;
    }
}

technique Branches_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND BranchVS_Shadow( );
        PS_COMPILE_COMMAND BranchPS_Shadow( );

        CullMode = CCW;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}
