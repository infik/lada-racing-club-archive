//--------------------------------------------------------------------------------------
// File: Instancing.fx
//
// The effect file for the Instancing sample.  
// 
// Copyright (c) Microsoft Corporation. All rights reserved.
//--------------------------------------------------------------------------------------


//--------------------------------------------------------------------------------------
// Global variables
//--------------------------------------------------------------------------------------
texture tex_diffuse : DIFF_TEXTURE;		// texture for scene rendering
float4x4 mWorldViewProj:WORLDVIEWPROJECTION : register(c0); // World matrix for object

// only used for vs_2_0 Shader Instancing
#define g_nNumBatchInstance 120
float4 g_Instance_Position[g_nNumBatchInstance] : INSTANCEARRAY_POSITION: register(c4);
float4 g_Instance_Color[g_nNumBatchInstance] : INSTANCEARRAY_COLOR : register(c124);
float3 g_wind_dir: register(c244) = float3(0.8,0.2,0) ;
float2 g_sincost : PARAM : register(c245) = float2(0,1);

//-----------------------------------------------------------------------------
// Texture samplers
//-----------------------------------------------------------------------------
sampler SamplerDiff =
sampler_state
{
    Texture = <tex_diffuse>;
    MinFilter = Linear;
    MagFilter = Linear;
    MipFilter = Linear;
};

//-----------------------------------------------------------------------------
// Name: VS_ShaderInstancing
// Type: Vertex shader (Shader Instancing)
// Desc: This shader computes standard transform and lighting for unlit, texture-mapped triangles.
//-----------------------------------------------------------------------------
void VS_ShaderInstancing( float4 vPos : POSITION,
						float3 vNormal : NORMAL,
						float2 vTex0 : TEXCOORD0,
						float vInstanceIndex : TEXCOORD1,
						out float4 oPos : POSITION,
						out float4 oColor : COLOR0,
						out float2 oTex0 : TEXCOORD0 )
{
	// Use the fourth component of the vBoxInstance to rotate the box:
	float4 vInstance = g_Instance_Position[vInstanceIndex];
	float4 col = g_Instance_Color[vInstanceIndex]; 
	float s = vInstance.w;
	float c = col.a;
		

	float4 vRotatedPos = vPos;
	vRotatedPos.x = c * vPos.x - s*vPos.y;
	vRotatedPos.y = s * vPos.x + c*vPos.y;
	vRotatedPos.xyz+= g_wind_dir*((g_sincost.x*c+g_sincost.y*s)*(vPos.z*(0.5+vPos.z*0.06)));
	
	vRotatedPos.xyz += vInstance.xyz;
	
	// Transform the position from object space to homogeneous projection space
	oPos = mul( vRotatedPos, mWorldViewProj);
	// Just copy the texture coordinate & color through
	oTex0 = vTex0;
	oColor = float4(col.rgb,1);
}


//-----------------------------------------------------------------------------
// Name: PS
// Type: Pixel shader
// Desc: This shader outputs the pixel's color by modulating the texture's
//		 color with diffuse material color
//-----------------------------------------------------------------------------
float4 PS(	float2 vTex0 : TEXCOORD0,
			float4 vColor : COLOR0 ) : COLOR0
{
    // Lookup texture and modulate it with diffuse
    return tex2D(SamplerDiff, vTex0 ) * vColor;
}



//-----------------------------------------------------------------------------
// Name: TShader_Instancing
// Type: Technique
// Desc: Renders scene through Shader Instancing (batching)
//-----------------------------------------------------------------------------
technique TShader_Instancing
{
    pass P0
    {
        VertexShader = compile vs_2_0 VS_ShaderInstancing();
        PixelShader  = compile ps_1_1 PS();
       
    }
}
