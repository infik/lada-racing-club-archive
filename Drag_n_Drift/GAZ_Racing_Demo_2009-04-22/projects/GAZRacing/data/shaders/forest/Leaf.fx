///////////////////////////////////////////////////////////////////////  
//  Leaf Shaders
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
//  Leaf-specific global variables

// vs
float4      g_avLeafAngles[MAX_NUM_LEAF_ANGLES]; // each element: .x = rock angle, .y = rustle angle
                                                 // each element is a float4, even though only a float2 is needed, to facilitate
                                                 // fast uploads on all platforms (one call to upload whole array)
float4      g_vLeafAngleScalars;                 // each tree model has unique scalar values: .x = rock scalar, .y = rustle scalar
float4x4    g_mLeafUnitSquare =                  // unit leaf card that's turned towards the camera and wind-rocked/rustled by the
            {                                    // vertex shader.  card is aligned on YZ plane and centered at (0.0f, 0.0f, 0.0f)
                float4(0.0f, 0.5f, 0.5f, 0.0f), 
                float4(0.0f, -0.5f, 0.5f, 0.0f), 
                float4(0.0f, -0.5f, -0.5f, 0.0f), 
                float4(0.0f, 0.5f, -0.5f, 0.0f)
            };

// ps (none)


///////////////////////////////////////////////////////////////////////  
//  Leaf VS Ouput, PS Input

struct SLeafCardInput
{
    float4   vPosition   : POSITION;  // xyz = position,  w = corner index
    float2   vDiffuseUV  : TEXCOORD0; // xy = diffuse texcoords
    float2   vWindParams : TEXCOORD1;
    float4   vTexCoord1  : TEXCOORD2; // .x = width, .y = height, .z = pivot x, .w = pivot.y
    float4   vTexCoord2  : TEXCOORD3; // .x = angle.x, .y = angle.y, .z = wind angle index, .w = dimming

    float4   vNormal     : NORMAL;    // xyz = normal
#ifdef LEAF_NORMAL_MAPPING
    float4   vTangent    : TANGENT;
#endif

    float4  TreePosAndScale  : BLENDWEIGHT0;
    float4  TreeRotationTrig : BLENDWEIGHT1;
    float4  WindMatrixOffset : BLENDWEIGHT2;
    float2  LodAndAlphaRef   : BLENDWEIGHT3;
};

struct SLeafMeshInput
{
    float4   vPosition   : POSITION;  // xyz = position,  w = wind angle index
    float2   vDiffuseUV  : TEXCOORD0; // xy = diffuse texcoords
    float2   vWindParams : TEXCOORD1;
    float4   vOrientQuat : TEXCOORD2; // xyzw = quaternion
    float4   vOffset     : TEXCOORD3; // xyz = mesh placement position, w = dimming

    float4   vNormal     : NORMAL;     // xyz = normal xyz
#ifdef LEAF_NORMAL_MAPPING
    float4   vTangent    : TANGENT;
#endif
//    float4   vOrientX : TEXCOORD4;
//    float4   vOrientZ : TEXCOORD5;

    float4  TreePosAndScale  : BLENDWEIGHT0;
    float4  TreeRotationTrig : BLENDWEIGHT1;
    float   WindMatrixOffset : BLENDWEIGHT2;
    float2  LodAndAlphaRef   : BLENDWEIGHT3;
};

struct SLeafOutput_PosUV
{
    float4  vPosition      : POSITION;
    float4  vBaseTexCoords : TEXCOORD0;
};

///////////////////////////////////////////////////////////////////////  

SLeafOutput_PosUV LeafCardVS_PosUV(SLeafCardInput In)
{
    // this will be fed to the leaf pixel shader
    SLeafOutput_PosUV sOutput;
    
    // define attribute aliases for readability
    float fAzimuth = g_vCameraAngles.x;      // camera azimuth for billboarding
    float fPitch = g_vCameraAngles.y;        // camera pitch for billboarding
    float2 vSize = In.vTexCoord1.xy;            // leaf card width & height
    int nCorner = In.vPosition.w;               // which card corner this vertex represents [0,3]
    float fRotAngleX = In.vTexCoord2.x;         // angle offset for leaf rocking (helps make it distinct)
    float fRotAngleY = In.vTexCoord2.y;         // angle offset for leaf rustling (helps make it distinct)
    float fWindAngleIndex = In.vTexCoord2.z;    // which wind matrix this leaf card will follow
    float2 vPivotPoint = In.vTexCoord1.zw;      // point about which card will rock and rustle

    float3 vPosition = In.vPosition.xyz;
    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vPosition.xz = float2(dot(In.TreeRotationTrig.ywz, vPosition.xyz), dot(In.TreeRotationTrig.xwy, vPosition.xyz));
#else
    vPosition.xy = float2(dot(In.TreeRotationTrig.yxw, vPosition.xyz), dot(In.TreeRotationTrig.zyw, vPosition.xyz));
#endif
    
    // compute new position from wind effect
    vPosition.xyz = WindEffect3(vPosition.xyz, In.vWindParams, In.WindMatrixOffset);
    
    // compute rock and rustle values (all trees share the g_avLeafAngles table, but each can be scaled uniquely)
    float2 vLeafRockAndRustle = g_vLeafAngleScalars.xy * g_avLeafAngles[fWindAngleIndex].xy;
        
    // access g_mLeafUnitSquare matrix with corner index and apply scales
#ifdef UPVECTOR_POS_Y
    float3 vPivotedPoint = g_mLeafUnitSquare[nCorner].xzy;
#else
    float3 vPivotedPoint = g_mLeafUnitSquare[nCorner].xyz;
#endif

    // adjust by pivot point so rotation occurs around the correct point
    vPivotedPoint.yz += vPivotPoint;
#ifdef UPVECTOR_POS_Y
    float3 vCorner = vPivotedPoint * vSize.xyx;
#else
    float3 vCorner = vPivotedPoint * vSize.xxy;
#endif

    // rock & rustling on the card corner
    // * note: The bulk of the LeafCardVS instructions come from this section of code. Please use the
    //         code commented out just below this block if you want a quick and dirty approximation
    //         of the wind as tuned in CAD as opposed to this 100% faithful implementation.  Using the
    //         shorter code reduces the compiled shader length by ~25%.
    //         
#ifdef UPVECTOR_POS_Y
    float3x3 matRotation = RotationMatrix_yAxis(fAzimuth + fRotAngleX);
    matRotation = mul(matRotation, RotationMatrix_zAxis(fPitch + fRotAngleY));
    matRotation = mul(matRotation, RotationMatrix_yAxis(-vLeafRockAndRustle.y));
    matRotation = mul(matRotation, RotationMatrix_xAxis(vLeafRockAndRustle.x));
#else
    float3x3 matRotation = RotationMatrix_zAxis(fAzimuth + fRotAngleX);
    matRotation = mul(matRotation, RotationMatrix_yAxis(fPitch + fRotAngleY));
    matRotation = mul(matRotation, RotationMatrix_zAxis(vLeafRockAndRustle.y));
    matRotation = mul(matRotation, RotationMatrix_xAxis(vLeafRockAndRustle.x));
#endif
    /* quick & dirty rock/rustle code
#ifdef UPVECTOR_POS_Y
    float3x3 matRotation = RotationMatrix_yAxis(fAzimuth + fRotAngleX + vLeafRockAndRustle.y);
    matRotation = mul(matRotation, RotationMatrix_zAxis(fPitch + fRotAngleY + vLeafRockAndRustle.x));
#else
    float3x3 matRotation = RotationMatrix_zAxis(fAzimuth + fRotAngleX);
    matRotation = mul(matRotation, RotationMatrix_yAxis(fPitch + fRotAngleY));
    matRotation = mul(matRotation, RotationMatrix_zAxis(vLeafRockAndRustle.y));
    matRotation = mul(matRotation, RotationMatrix_xAxis(vLeafRockAndRustle.x));
#endif
    */
    vCorner = mul(matRotation, vCorner);
    
    // place and scale the leaf card
    vPosition.xyz += vCorner;
    vPosition.xyz *= In.TreePosAndScale.w;

    // translate tree into position (must be done after the rotation)
    vPosition.xyz += In.TreePosAndScale.xyz;

    sOutput.vPosition = float4(vPosition.xyz, 1.0f);
    
    // pass through other texcoords exactly as they were received
    sOutput.vBaseTexCoords.xy = In.vDiffuseUV.xy;
    sOutput.vBaseTexCoords.z = 1.0f;
    sOutput.vBaseTexCoords.w = In.LodAndAlphaRef.y;

    return sOutput;
}

///////////////////////////////////////////////////////////////////////  

SLeafOutput_PosUV LeafMeshVS_PosUV(SLeafMeshInput In)
{
    // this will be fed to the leaf pixel shader
    SLeafOutput_PosUV sOutput;

    // define attribute aliases for readability
    float fWindAngleIndex = In.vPosition.w;       // which wind matrix this leaf card will follow
    
    float3 vPosition = In.vPosition.xyz;
    float3 vOffset = In.vOffset.xyz;

    // vOffset represents the location where the leaf mesh will be placed - here it is rotated into place
    // and has the wind effect motion applied to it
#ifdef UPVECTOR_POS_Y
    vOffset.xz = float2(dot(In.TreeRotationTrig.ywz, vOffset.xyz), dot(In.TreeRotationTrig.xwy, vOffset.xyz));
#else
    vOffset.xy = float2(dot(In.TreeRotationTrig.yxw, vOffset.xyz), dot(In.TreeRotationTrig.zyw, vOffset.xyz));
#endif
    vOffset.xyz = WindEffect3(vOffset.xyz, In.vWindParams, In.WindMatrixOffset);
    
    // compute rock and rustle values (all trees share the g_avLeafAngles table), but g_vLeafAngleScalars
    // scales the angles to match wind settings specified in SpeedTreeCAD
    float2 vLeafRockAndRustle = g_vLeafAngleScalars.xy * g_avLeafAngles[fWindAngleIndex].xy;
    
    // vPosition stores the leaf mesh geometry, not yet put into place at position vOffset.
    // leaf meshes rock and rustle, which requires rotations on two axes (rustling is not
    // useful on leaf mesh geometry)
    float3x3 matRockRustle = RotationMatrix_xAxis(vLeafRockAndRustle.x); // rock
    vPosition.xyz = mul(matRockRustle, vPosition.xyz);
    
/*
    float3 vOrientX = In.vOrientX.xyz;
    float3 vOrientZ = In.vOrientZ.xyz;
    // build mesh orientation matrix - cannot be done beforehand on CPU due to wind effect / rotation order issues.
    // it is used to orient each mesh into place at vOffset
    float3 vOrientY = cross(vOrientX, vOrientZ);
#ifdef UPVECTOR_POS_Y
    vOrientY = -vOrientY;
#endif
    float3x3 matOrientMesh =
    {
        vOrientX, vOrientY, vOrientZ
    };
    
    // apply orientation matrix to the mesh positon & normal
    vPosition.xyz = mul(matOrientMesh, vPosition.xyz);
//*/
    vPosition.xyz = RotateByQuat(In.vOrientQuat, vPosition.xyz);

    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vPosition.xz = float2(dot(In.TreeRotationTrig.ywz, vPosition.xyz), dot(In.TreeRotationTrig.xwy, vPosition.xyz));
#else
    vPosition.xy = float2(dot(In.TreeRotationTrig.yxw, vPosition.xyz), dot(In.TreeRotationTrig.zyw, vPosition.xyz));
#endif

    // put oriented mesh into place at rotated and wind-affected vOffset
    vPosition.xyz += vOffset.xyz;

    // scale the geometry (each tree instance can be uniquely scaled)
    vPosition.xyz *= In.TreePosAndScale.w;
    
    // translate tree into position (must be done after the rotation)
    vPosition.xyz += In.TreePosAndScale.xyz;
    
    sOutput.vPosition = float4(vPosition.xyz, 1.0f);
    
    // pass through other texcoords exactly as they were received
    sOutput.vBaseTexCoords.xy = In.vDiffuseUV.xy;
    sOutput.vBaseTexCoords.z = 1.0f;
    sOutput.vBaseTexCoords.w = In.LodAndAlphaRef.y;

    return sOutput;
}

///////////////////////////////////////////////////////////////////////  

struct SLeafOutput
{
    SLeafOutput_PosUV _PosUV;

#ifdef LEAF_NORMAL_MAPPING
#ifdef USE_FOG
    float4 vNormal        : TEXCOORD1;
#else
    float3 vNormal        : TEXCOORD1;
#endif
#else
    float4 vColor         : COLOR0;
#ifdef USE_FOG
    float fFog            : TEXCOORD1;  // using FOG here causes a ps_2_0 compilation failure
#endif
#endif
    float4  vScreenPos    : TEXCOORD2;
};


///////////////////////////////////////////////////////////////////////  
//  LeafCardVS
//
//  Leaf card geometry vertex shader

SLeafOutput LeafCardVS(SLeafCardInput In)
{
    // this will be fed to the leaf pixel shader
    SLeafOutput sOutput;
    sOutput._PosUV = LeafCardVS_PosUV(In);
    float4 vPosition = sOutput._PosUV.vPosition;
    
    float3 vNormal = In.vNormal;
    
    // define attribute aliases for readability
    float fDimming = In.vTexCoord2.w;           // interior leaves are darker (range = [0.0,1.0])

    // rotate the whole tree (each tree instance can be uniquely rotated) - use optimized z-axis rotation
    // algorithm where float(sin(a), cos(a), -sin(a), 0.0f) is uploaded instead of angle a
#ifdef UPVECTOR_POS_Y
    vNormal.xz = float2(dot(In.TreeRotationTrig.ywz, vNormal.xyz), dot(In.TreeRotationTrig.xwy, vNormal.xyz));
#else
    vNormal.xy = float2(dot(In.TreeRotationTrig.yxw, vNormal.xyz), dot(In.TreeRotationTrig.zyw, vNormal.xyz));
#endif
    
    // perturb normal for wind effect (optional - not previewed or tunable in CAD)
    /*
#ifdef UPVECTOR_POS_Y
    vNormal.xyz += 0.15f * vLeafRockAndRustle.xxy;
#else
    vNormal.xyz += 0.15f * vLeafRockAndRustle.xyx;
#endif
    vNormal = normalize(vNormal);
    */

#ifdef LEAF_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)
    // rotate the tangent by this instance's rotation and derive the binormal from the normal & tangent 
    // in order to keep vertex attribute count lower
    float3 vTangent = In.vTangent;
#ifdef UPVECTOR_POS_Y
    vTangent.xz = float2(dot(In.TreeRotationTrig.ywz, vTangent.xyz), dot(In.TreeRotationTrig.xwy, vTangent.xyz));
#else
    vTangent.xy = float2(dot(In.TreeRotationTrig.yxw, vTangent.xyz), dot(In.TreeRotationTrig.zyw, vTangent.xyz));
#endif
    float3 vBinormal = -cross(vNormal.xyz, vTangent);
    
    // 0.5f + 0.5f * expr not used since texcoords aren't clamped to [0,1] range - this approach saves
    // several instructions
    sOutput.vNormal.x = dot(g_vLightDir.xyz, vTangent.xyz);
    sOutput.vNormal.y = dot(g_vLightDir.xyz, vBinormal.xyz);
    sOutput.vNormal.z = dot(g_vLightDir.xyz, vNormal.xyz);
    
    sOutput.vNormal.xyz *= fDimming;
#else    
    // compute the leaf lighting (not using normal mapping, but per-vertex lighting)
    sOutput.vColor.rgb = fDimming * LightDiffuse(vPosition.xyz, vNormal.xyz, g_vLightDir, g_vLightDiffuse.rgb, g_vMaterialDiffuse.rgb);
    sOutput.vColor.a = 1.0f;
#endif

    // project position to the screen
    sOutput._PosUV.vPosition = vPosition = mul(g_mModelViewProj, float4(vPosition.xyz, 1.0f));
    
#ifdef USE_FOG      
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
#ifdef LEAF_NORMAL_MAPPING
    sOutput.vNormal.w = FogValue(vPosition.z);
#else
    sOutput.fFog = FogValue(vPosition.z);
#endif
#endif
    sOutput.vScreenPos = VS_ScreenPos(vPosition);
    return sOutput;
}


///////////////////////////////////////////////////////////////////////  
//  LeafMeshVS

SLeafOutput LeafMeshVS(SLeafMeshInput In)
{
    // this will be fed to the leaf pixel shader
    SLeafOutput sOutput;
    sOutput._PosUV = LeafMeshVS_PosUV(In);
    float4 vPosition = sOutput._PosUV.vPosition;
    
    // define attribute aliases for readability
    float fDimming = In.vOffset.w;              // interior leaves are darker (range = [0.0,1.0])

    float3 vNormal = In.vNormal.xyz;
#ifdef UPVECTOR_POS_Y
    vNormal.xz = float2(dot(In.TreeRotationTrig.ywz, vNormal.xyz), dot(In.TreeRotationTrig.xwy, vNormal.xyz));
#else
    vNormal.xy = float2(dot(In.TreeRotationTrig.yxw, vNormal.xyz), dot(In.TreeRotationTrig.zyw, vNormal.xyz));
#endif

    // compute the leaf lighting (not using normal mapping, but per-vertex lighting)
#ifdef LEAF_NORMAL_MAPPING
    // setup per-pixel normal mapping  (assumes normalized light direction)
    // rotate the tangent by this instance's rotation and derive the binormal from the normal & tangent 
    // in order to keep vertex attribute count lower
    float3 vTangent = In.vTangent.xyz;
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
    
    sOutput.vNormal.xyz *= fDimming;

//	sOutput.vNormal.z = mul((float3x3)g_mModelView, vNormal.xyz).z;
#else
    sOutput.vColor.rgb = fDimming * LightDiffuse(vPosition.xyz, vNormal.xyz, g_vLightDir, g_vLightDiffuse.rgb, g_vMaterialDiffuse.rgb);
    sOutput.vColor.a = 1.0f;
#endif

    // project position to the screen
    sOutput._PosUV.vPosition = vPosition = mul(g_mModelViewProj, float4(vPosition.xyz, 1.0f));
    
#ifdef USE_FOG      
    // calc fog (cheap in vertex shader, relatively expensive later in the pixel shader)
#ifdef LEAF_NORMAL_MAPPING
    sOutput.vNormal.w = FogValue(vPosition.z);
#else
    sOutput.fFog = FogValue(vPosition.z);
#endif
#endif
    sOutput.vScreenPos = VS_ScreenPos(vPosition);
    return sOutput;
}


///////////////////////////////////////////////////////////////////////  
//  LeafPS
//
//  Leaf geometry pixel shader, shared by both leaf cards and mshes.  This 
//  shader processes only one layer:
//      - diffuse composite leaf/Leaf map
//
//  There is no self-shadow layer used in the leaf geometry.

float4 LeafPS_AlphaTest(SLeafOutput_PosUV In)
{
    // look up the diffuse map layer
    float4 res = tex2D(samCompositeDiffuseLeafMap, In.vBaseTexCoords.xy);
    clip(res.a - In.vBaseTexCoords.w);
    return res;
}

float4 LeafPS(uniform bool dyn_shadow, SLeafOutput In, float vFace : VFACE) : COLOR
{
    // look up the diffuse layer
    float4 texDiffuse = LeafPS_AlphaTest(In._PosUV);

#ifdef LEAF_NORMAL_MAPPING
    // since the normal map normal values (normally ranged [-1,1]) are stored
    // as a color value (ranged [0,1]), they must be uncompressed.  a dot product 
    // is used to compute the diffuse lighting contribution.
    float4 texNormal = tex2D(samCompositeNormalLeafMap, In._PosUV.vBaseTexCoords.xy);
    texNormal = 2.0f * (texNormal - 0.5f);
//    texNormal.z *= -sign(vFace);
    float fDot = saturate(dot(texNormal, In.vNormal.xyz));

//	float v = /*In.vNormal.z */ vFace;
//	return float4(saturate(v)*0.75 + 0.25, 0.25, saturate(-v)*0.75 + 0.25, texDiffuse.a);
#endif
    
    // compute the ambient contribution (pulled from the diffuse map)
    float3 vAmbient = texDiffuse.xyz * g_vLightAmbient.xyz * g_vMaterialAmbient.xyz;

    // compute the full lighting equation, including diffuse and ambient values and
    // their respective scales.
#ifdef LEAF_NORMAL_MAPPING
    float3 vColor3 = texDiffuse.rgb * fDot * g_fDiffuseScale * g_vLightDiffuse.rgb;
#else
    float3 vColor3 = In.vColor.rgb * texDiffuse.rgb * g_fDiffuseScale;
#endif
//    if (dyn_shadow) vColor3 *= PS_ScreenShadow(In.vScreenPos);

    float4 vColor = float4(vColor3 + vAmbient, texDiffuse.a);
#ifdef USE_FOG
    // if fog is active, interpolate between the unfogged color and the fog color
    // based on vertex shader fog value
#ifdef LEAF_NORMAL_MAPPING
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

technique LeafCards
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafCardVS();
        PS_COMPILE_COMMAND LeafPS(true);

        CullMode = NONE;
    }
}
technique LeafCards_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafCardVS();
        PS_COMPILE_COMMAND LeafPS(false);

        CullMode = NONE;
    }
}

technique LeafMeshes
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafMeshVS();
        PS_COMPILE_COMMAND LeafPS(true);

        CullMode = NONE;
    }
}
technique LeafMeshes_Reflect
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafMeshVS();
        PS_COMPILE_COMMAND LeafPS(false);

        CullMode = NONE;
    }
}

///////////////////////////////////////////////////////////////////////  
// Deferred & Shadow
///////////////////////////////////////////////////////////////////////  

struct SLeafOutput_Deferred
{
    SLeafOutput_PosUV _PosUV;
    SOutput_Deferred _Deferred;
};

struct SLeafOutput_Shadow
{
    SLeafOutput_PosUV _PosUV;
};

SLeafOutput_Deferred LeafCardVS_Deferred(SLeafCardInput In)
{
    SLeafOutput_Deferred sOutput;
    sOutput._PosUV = LeafCardVS_PosUV(In);
    sOutput._Deferred = VS_Deferred(sOutput._PosUV.vPosition);
    return sOutput;
};
SLeafOutput_Deferred LeafMeshVS_Deferred(SLeafMeshInput In)
{
    SLeafOutput_Deferred sOutput;
    sOutput._PosUV = LeafMeshVS_PosUV(In);
    sOutput._Deferred = VS_Deferred(sOutput._PosUV.vPosition);
    return sOutput;
};

SLeafOutput_Shadow LeafCardVS_Shadow(SLeafCardInput In)
{
    SLeafOutput_Shadow sOutput;
    sOutput._PosUV = LeafCardVS_PosUV(In);
    VS_Shadow(sOutput._PosUV.vPosition);
    return sOutput;
}
SLeafOutput_Shadow LeafMeshVS_Shadow(SLeafMeshInput In)
{
    SLeafOutput_Shadow sOutput;
    sOutput._PosUV = LeafMeshVS_PosUV(In);
    VS_Shadow(sOutput._PosUV.vPosition);
    return sOutput;
}

void LeafPS_Deferred(SLeafOutput_Deferred In, out float4 outColor0 : COLOR0, out float4 outColor1 : COLOR1, out float4 outColor2 : COLOR2)
{
    LeafPS_AlphaTest(In._PosUV);
    PS_Deferred(In._Deferred, outColor0, outColor1, outColor2);
}

float4 LeafPS_Shadow(SLeafOutput_Shadow In) : COLOR
{
    LeafPS_AlphaTest(In._PosUV);
    return PS_Shadow();
}

technique LeafCards_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafCardVS_Deferred( );
        PS_COMPILE_COMMAND LeafPS_Deferred( );

        CullMode = NONE;
    }
}
technique LeafCards_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafCardVS_Shadow( );
        PS_COMPILE_COMMAND LeafPS_Shadow( );

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}

technique LeafMeshes_Deferred
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafMeshVS_Deferred( );
        PS_COMPILE_COMMAND LeafPS_Deferred( );

        CullMode = NONE;
    }
}
technique LeafMeshes_Shadow
{
    pass P0
    {          
        VS_COMPILE_COMMAND LeafMeshVS_Shadow( );
        PS_COMPILE_COMMAND LeafPS_Shadow( );

        CullMode = NONE;

        ColorWriteEnable = 0;
        SlopeScaleDepthBias = 2.0;
        DepthBias = 0.0000001;
    }
}
