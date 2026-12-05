///////////////////////////////////////////////////////////////////////  
//  Frond Shaders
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
//  Frond-specific global variables

// vs (none)

// ps (none)


///////////////////////////////////////////////////////////////////////  
//  Texture samplers

// (none specific to the frond geometry)


///////////////////////////////////////////////////////////////////////  
//  Frond VS Ouput, PS Input

struct SFrondInput
{
    float4  vPosition   : POSITION;     // xyz = coords, w = lod fade hint
    float2  vDiffuseUV  : TEXCOORD0;    // xy = diffuse texcoords
    float2  vWindParams : TEXCOORD1;
    float4  vNormal     : NORMAL;       // xyz = normal
    float4  vTangent    : TANGENT;      // xyz = tangent (binormal is derived from normal and tangent)

    float4  TreePosAndScale  : BLENDWEIGHT0;
    float4  TreeRotationTrig : BLENDWEIGHT1;
    float4  WindMatrixOffset : BLENDWEIGHT2;
    float2  LodAndAlphaRef   : BLENDWEIGHT3;
};

struct SFrondOutput_PosUV
{
    float4  vPosition         : POSITION;
    float4  vDiffuseTexCoords : TEXCOORD0;
};

SFrondOutput_PosUV FrondVS_PosUV(SFrondInput In)
{
    // this will be fed to the frond pixel shader
    SFrondOutput_PosUV sOutput;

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
    
    // compute new position from wind effect
    vPosition.xyz = WindEffect3(vPosition.xyz, In.vWindParams, In.WindMatrixOffset);
    
    // translate tree into position (must be done after the rotation)
    vPosition.xyz += In.TreePosAndScale.xyz;

    sOutput.vPosition = vPosition;
    
    // pass through other texcoords exactly as they were received
    sOutput.vDiffuseTexCoords.xy = In.vDiffuseUV.xy;

#ifdef INTERMEDIATE_FRONDBRANCH_FADING
    // compute some fade value (0.0 = transparent, 1.0 = opaque)
    float fLodFadeHint = In.vPosition.w;
    sOutput.vDiffuseTexCoords.z = ComputeFadeValue2(fLodFadeHint, In.LodAndAlphaRef.x, g_fFrondFadeDistance);
#else
    sOutput.vDiffuseTexCoords.z = 1.0f;
#endif
    sOutput.vDiffuseTexCoords.w = In.LodAndAlphaRef.y;
    
    return sOutput;
}

///////////////////////////////////////////////////////////////////////  


struct SFrondOutput
{
    SFrondOutput_PosUV _PosUV;

#ifdef FROND_NORMAL_MAPPING
#ifdef USE_FOG
    float4 vNormal              : TEXCOORD2;
#else
    float3 vNormal              : TEXCOORD2;
#endif
#else
    float4 vColor               : COLOR0;
#ifdef USE_FOG
    float fFog                  : TEXCOORD2;    // using FOG here causes a ps_2_0 compilation failure
#endif
#endif
    float4  vScreenPos          : TEXCOORD3;
};


///////////////////////////////////////////////////////////////////////  
//  FrondVS
//
//  Frond geometry vertex shader

SFrondOutput FrondVS(SFrondInput In)
{
    // this will be fed to the frond pixel shader
    SFrondOutput sOutput;
    sOutput._PosUV = FrondVS_PosUV(In);
    float4 vPosition = sOutput._PosUV.vPosition;

    float3 vNormal = In.vNormal.xyz;
    
    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vNormal.xz = float2(dot(In.TreeRotationTrig.ywz, vNormal.xyz), dot(In.TreeRotationTrig.xwy, vNormal.xyz));
#else
    vNormal.xy = float2(dot(In.TreeRotationTrig.yxw, vNormal.xyz), dot(In.TreeRotationTrig.zyw, vNormal.xyz));
#endif
    
#ifdef FROND_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)
    float3 vTangent = In.vTangent.xyz;
   
    // rotate the tangent by this instance's rotation and derive the binormal from the normal & tangent 
    // in order to keep vertex attribute count lower
#ifdef UPVECTOR_POS_Y
    vTangent.xz = float2(dot(In.TreeRotationTrig.ywz, vTangent.xyz), dot(In.TreeRotationTrig.xwy, vTangent.xyz));
#else
    vTangent.xy = float2(dot(In.TreeRotationTrig.yxw, vTangent.xyz), dot(In.TreeRotationTrig.zyw, vTangent.xyz));
#endif
    float3 vBinormal = -cross(vNormal.xyz, vTangent);

    //orient normal to the camera (for double side material)
    //vNormal.xyz *= -sign(mul((float3x3)g_mModelView, vNormal.xyz).z);

    // 0.5f + 0.5f * expr not used since texcoords aren't clamped to [0,1] range - this approach saves
    // several instructions
    sOutput.vNormal.x = dot(g_vLightDir.xyz, vTangent.xyz);
    sOutput.vNormal.y = dot(g_vLightDir.xyz, vBinormal.xyz);
    sOutput.vNormal.z = dot(g_vLightDir.xyz, vNormal.xyz);

//	sOutput.vNormal.z = mul((float3x3)g_mModelView, vNormal.xyz).z;
#else
    // compute the frond lighting (not using normal mapping, but per-vertex lighting)
    sOutput.vColor = float4(LightDiffuse(vPosition.xyz, vNormal.xyz, g_vLightDir.xyz, g_vLightDiffuse.xyz, g_vMaterialDiffuse.xyz), 1.0f);
#endif
    
    
    // project position to the screen
    sOutput._PosUV.vPosition = vPosition = mul(g_mModelViewProj, float4(vPosition.xyz, 1.0f));
    
#ifdef USE_FOG      
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
#ifdef FROND_NORMAL_MAPPING
    sOutput.vNormal.w = FogValue(vPosition.z);
#else
    sOutput.fFog = FogValue(vPosition.z);
#endif
#endif
    
    sOutput.vScreenPos = VS_ScreenPos(vPosition);
    return sOutput;
}


///////////////////////////////////////////////////////////////////////  
//  FrondPS
//
//  Frond geometry pixel shader.  This shader can process up to two texture layers:
//      - diffuse composite leaf/frond map
//      - self-shadow map (greyscale composite map generated via SpeedTreeCAD)

float4 FrondPS_AlphaTest(SFrondOutput_PosUV In)
{
    // look up the diffuse map layer
    float4 res = tex2D(samCompositeDiffuseLeafMap, In.vDiffuseTexCoords.xy);
#ifdef INTERMEDIATE_FRONDBRANCH_FADING
    float fFade = In.vDiffuseTexCoords.z;
    res.a *= fFade;
#endif
    clip(res.a - In.vDiffuseTexCoords.w);
    return res;
}

float4 FrondPS(uniform bool dyn_shadow, SFrondOutput In, float vFace : VFACE) : COLOR
{
    // look up the diffuse layer
    float4 texDiffuse = FrondPS_AlphaTest(In._PosUV);

#ifdef FROND_NORMAL_MAPPING
    // since the normal map normal values (normally ranged [-1,1]) are stored
    // as a color value (ranged [0,1]), they must be uncompressed.  a dot product 
    // is used to compute the diffuse lighting contribution.
    float3 texNormal = tex2D(samCompositeNormalLeafMap, In._PosUV.vDiffuseTexCoords.xy).rgb;
    texNormal = 2.0f * (texNormal - 0.5f);
    float fDot = saturate(dot(texNormal, In.vNormal.rgb));
//	float v = In.vNormal.z * vFace;
//	return float4(saturate(v)*0.5 + 0.5, 0.5, saturate(-v)*0.5 + 0.5, 1);
#endif
    
    // compute the ambient contribution (pulled from the diffuse map)
    float3 vAmbient = texDiffuse.xyz * g_vLightAmbient.xyz * g_vMaterialAmbient.xyz;

    // compute the full lighting equation, including diffuse and ambient values and
    // their respective scales.
#ifdef FROND_NORMAL_MAPPING
    float3 vColor3 = texDiffuse.rgb * fDot * g_fDiffuseScale * g_vLightDiffuse.rgb;
#else
    float3 vColor3 = In.vColor.rgb * texDiffuse.rgb * g_fDiffuseScale;
#endif
    if (dyn_shadow) vColor3 *= PS_ScreenShadow(In.vScreenPos);

    // compute the full lighting value
    float4 vColor = float4(vColor3 + vAmbient, texDiffuse.a);
    
#ifdef USE_FOG
    // if fog is active, interpolate between the unfogged color and the fog color
    // based on vertex shader fog value
#ifdef FROND_NORMAL_MAPPING
    float fFogValue = In.vNormal.w;
#else
    float fFogValue = In.fFog;
#endif
    vColor.xyz = lerp(g_vFogColor, vColor, fFogValue).xyz;
#endif

    return vColor;
}


///////////////////////////////////////////////////////////////////////  
//  Techniques

technique Fronds
{
    pass P0
    {          
        VS_COMPILE_COMMAND FrondVS();
        PS_COMPILE_COMMAND FrondPS(true);

        CullMode = NONE;
    }
}

technique Fronds_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND FrondVS();
        PS_COMPILE_COMMAND FrondPS(false);

        CullMode = NONE;
    }
}

///////////////////////////////////////////////////////////////////////  
// Deferred & Shadow
///////////////////////////////////////////////////////////////////////  

struct SFrondOutput_Deferred
{
    SFrondOutput_PosUV _PosUV;
    SOutput_Deferred _Deferred;
};

struct SFrondOutput_Shadow
{
    SFrondOutput_PosUV _PosUV;
};

SFrondOutput_Deferred FrondVS_Deferred(SFrondInput In)
{
    SFrondOutput_Deferred sOutput;
    sOutput._PosUV = FrondVS_PosUV(In);
    sOutput._Deferred = VS_Deferred(sOutput._PosUV.vPosition);
    return sOutput;
};

SFrondOutput_Shadow FrondVS_Shadow(SFrondInput In)
{
    SFrondOutput_Shadow sOutput;
    sOutput._PosUV = FrondVS_PosUV(In);
    VS_Shadow(sOutput._PosUV.vPosition);
    return sOutput;
}

void FrondPS_Deferred(SFrondOutput_Deferred In, out float4 outColor0 : COLOR0, out float4 outColor1 : COLOR1, out float4 outColor2 : COLOR2)
{
    FrondPS_AlphaTest(In._PosUV);
    PS_Deferred(In._Deferred, outColor0, outColor1, outColor2);
}

float4 FrondPS_Shadow(SFrondOutput_Shadow In) : COLOR
{
    FrondPS_AlphaTest(In._PosUV);
    return PS_Shadow();
}



technique Fronds_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND FrondVS_Deferred( );
        PS_COMPILE_COMMAND FrondPS_Deferred( );

        CullMode = NONE;
    }
}

technique Fronds_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND FrondVS_Shadow( );
        PS_COMPILE_COMMAND FrondPS_Shadow( );

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}
