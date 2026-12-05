/*********************************************************************NVMH3****
File:  $Id: //sw/devtools/SDK/9.5/SDK/MEDIA/HLSL/SimpleTexPs.fx#1 $

Copyright NVIDIA Corporation 2002-2004
TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, THIS SOFTWARE IS PROVIDED
*AS IS* AND NVIDIA AND ITS SUPPLIERS DISCLAIM ALL WARRANTIES, EITHER EXPRESS
OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, IMPLIED WARRANTIES OF MERCHANTABILITY
AND FITNESS FOR A PARTICULAR PURPOSE.  IN NO EVENT SHALL NVIDIA OR ITS SUPPLIERS
BE LIABLE FOR ANY SPECIAL, INCIDENTAL, INDIRECT, OR CONSEQUENTIAL DAMAGES
WHATSOEVER (INCLUDING, WITHOUT LIMITATION, DAMAGES FOR LOSS OF BUSINESS PROFITS,
BUSINESS INTERRUPTION, LOSS OF BUSINESS INFORMATION, OR ANY OTHER PECUNIARY LOSS)
ARISING OUT OF THE USE OF OR INABILITY TO USE THIS SOFTWARE, EVEN IF NVIDIA HAS
BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.


Comments:
    A dead-simple cmpination of vertex and pixel shaders for dx8-class shading.
    Simple one-pass lambertian shading of a textured surface is the name
		of the game.

/************* TWEAKABLES **************/

float Script : STANDARDSGLOBAL <
    string UIWidget = "none";
    string ScriptClass = "object";
    string ScriptOrder = "standard";
    string ScriptOutput = "color";
    string Script = "Technique=t0;";
> = 0.8;

float4x4 WORLDVIEWIT : WORLDVIEWIT < string UIWidget="None"; >;
float4x4 WORLDVIEWPROJECTION : WorldViewProjection < string UIWidget="None"; >;
float4x4 VIEW : View < string UIWidget="None"; >;
float4x4 WORLDVIEW : WorldView < string UIWidget = "None"; >;
float4x4 WORLD : World < string UIWidget = "None"; >;


///////////////


float4 LightPos0 : Position
<
	string Object = "PointLight";
	string Space = "World";
> = {0.0f, 0.0f, 0.0f, 0.0f};

float4 LightColor0 : Diffuse
<
    string Object = "PointLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

float LightRange0
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1000.0;
    float UIStep = 1.0;
> = 50.0;


texture ColorTexture : TEX0
<
	string ResourceName = "default_color.dds";
    string ResourceType = "2D";
>;

sampler2D cmap = sampler_state
{
	Texture = <ColorTexture>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = None;
};

/******************************************************************************/

/* data from application vertex buffer */
struct appdata {
    float3 Position	: POSITION;
    float4 UV		: TEXCOORD0;
    float4 Normal	: NORMAL;
};

/* data passed from vertex shader to pixel shader */
struct vertexOutput {
    float4 HPosition	: POSITION;
    float2 TexCoord0	: TEXCOORD0;
    float4 diffCol	: COLOR0;
};

/*********** vertex shader ******/

vertexOutput lambVS(appdata IN)
{
	vertexOutput OUT;
	float3 Nn = normalize(mul(IN.Normal, WORLDVIEWIT).xyz);
   	float4 Po = float4(IN.Position.xyz,1);
	float3 Pw = mul(Po, WORLD).xyz;

	OUT.HPosition = mul(Po, WORLDVIEWPROJECTION);
	OUT.TexCoord0 = IN.UV.xy;
	
	float3 Ln = normalize(LightPos0.xyz - Pw);
	float ldn = dot(Ln,Nn);
   	float diffComp = max(0,ldn);
   	float dist        = length(LightPos0.xyz - Pw);
   	float attenuation = 1;//clamp(1 - dist/LightRange0, 0, 1);

	OUT.diffCol = diffComp * LightColor0 * attenuation;

	return OUT;
}

/********* pixel shader ********/

float4 myps(vertexOutput IN) : COLOR {
    float4 texColor = tex2D(cmap, IN.TexCoord0);
    float4 result = texColor * IN.diffCol;
    return result;
}

/*************/

technique t0 <
	string Script = "Pass=p0;";
> {
	pass p0  <
		string Script = "Draw=geometry;";
	> {		
		VertexShader = compile vs_1_1 lambVS();
		ZEnable = true;
		ZWriteEnable = true;
		CullMode = None;
		PixelShader = compile ps_1_1 myps();
	}
}

/***************************** eof ***/
