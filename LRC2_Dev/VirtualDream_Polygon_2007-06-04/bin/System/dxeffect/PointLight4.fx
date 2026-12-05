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


float3 LightPos[4];
float4 LightColor[4];
float  LightRange[4];


///////////////

float4 LightAmbient : Ambient
<
    string UIWidget = "Ambient Light Color";
    string Space = "material";
> = {0.3f, 0.3f, 0.3f, 1.0f};


float3 LightPos0 : Position_
<
	string Object = "PointLight";
	string Space = "World";
> = {-10.0f, 10.0f, -10.0f};

float4 LightColor0 : Diffuse_
<
    string Object = "PointLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

float LightRange0
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1000.0;
    float UIStep = 1.0;
> = 5.0;



float3 LightPos1 : Position_
<
	string Object = "PointLight";
	string Space = "World";
> = {-10.0f, 10.0f, -10.0f};

float4 LightColor1 : Diffuse_
<
    string Object = "PointLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

float LightRange1
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1000.0;
    float UIStep = 1.0;
> = 5.0;


float3 LightPos2 : Position_
<
	string Object = "PointLight";
	string Space = "World";
> = {-10.0f, 10.0f, -10.0f};

float4 LightColor2 : Diffuse_
<
    string Object = "PointLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

float LightRange2
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1000.0;
    float UIStep = 1.0;
> = 5.0;


float3 LightPos3 : Position_
<
	string Object = "PointLight";
	string Space = "World";
> = {-10.0f, 10.0f, -10.0f};

float4 LightColor3 : Diffuse_
<
    string Object = "PointLight";
> = {1.0f, 1.0f, 1.0f, 1.0f};

float LightRange3
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1000.0;
    float UIStep = 1.0;
> = 5.0;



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

	LightPos[0]   = LightPos0;
	LightColor[0] = LightColor0;
	LightRange[0] = LightRange0;

	LightPos[1]   = LightPos1;
	LightColor[1] = LightColor1;
	LightRange[1] = LightRange1;
       
	LightPos[2]   = LightPos2;
	LightColor[2] = LightColor2;
	LightRange[2] = LightRange2;
    
	LightPos[3]   = LightPos3;
	LightColor[3] = LightColor3;
	LightRange[3] = LightRange3;

	float3 Nn = normalize(mul(IN.Normal, WORLDVIEWIT).xyz);
   	float4 Po = float4(IN.Position.xyz,1);
	float3 Pw = mul(Po, WORLD).xyz;

	OUT.HPosition = mul(Po, WORLDVIEWPROJECTION);
	OUT.TexCoord0 = IN.UV.xy;
	OUT.diffCol = float4(0,0,0,0); 
	

	for (int i=0; i<4; i++)
	{
		float3 Ln = normalize(LightPos[i].xyz - Pw);
		float ldn = dot(Ln,Nn);
	   	float diffComp = max(0,ldn);
	   	float dist        = length(LightPos[i].xyz - Pw);
   		float attenuation = clamp(1 - dist/LightRange[i], 0, 1);

		OUT.diffCol += diffComp * LightColor[i] * attenuation;
	}

	OUT.diffCol += LightAmbient;
	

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
