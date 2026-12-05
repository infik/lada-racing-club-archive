
/*** Generated through Lumonix shaderFX  by: Lucky! in 3dsmax at: 22.12.2006 18:49:34  ***/ 


//Assigning map channel 1 to texcoord zero shouldn't be required, but it's a work around for a bug in Max 
int texcoord0 : Texcoord 
<
	int Texcoord = 0;
	int MapChannel = 1;
>;

int texcoord1 : Texcoord 
<
	int Texcoord = 1;
	int MapChannel = 2;
>;

texture LightMap : LightMap
<
	string Name = "ShaderFX_white.dds";
	string UIName = "Light Map";
	string ResourceType = "2D";
	int MipLevels = 1;
>;
 
sampler2D LightMapSampler = sampler_state
{
	Texture = <LightMap>;
	MinFilter = LINEAR;
	MagFilter = LINEAR;
	MipFilter = LINEAR;
};
 
float4 AmbientColor
<
	string UIName = "Ambient Color";
> = {0.0588235f, 0.0588235f, 0.0588235f, 1.0f };
 
 
texture DiffuseTexture : DiffuseMap
<
	string Name = "D_cobblestones.dds";
	string UIName = "Diffuse Texture";
	string ResourceType = "2D";
>;
 
sampler2D DiffuseTextureSampler = sampler_state
{
	Texture = <DiffuseTexture>;
	MinFilter = LINEAR;
	MagFilter = LINEAR;
	MipFilter = LINEAR;
};
 
float4 DiffuseColor : Diffuse
<
	string UIName = "Diffuse Color";
> = {1.0f, 1.0f, 1.0f, 1.0f };
 
 
texture SpecTexture : SpecularMap
<
	string Name = "ShaderFX_white.dds";
	string UIName = "Specular Texture";
	string ResourceType = "2D";
>;
 
sampler2D SpecTextureSampler = sampler_state
{
	Texture = <SpecTexture>;
	MinFilter = LINEAR;
	MagFilter = LINEAR;
	MipFilter = LINEAR;
};
 
float4 SpecColor : Specular
<
	string UIName = "Specular Color";
> = {0.345098f, 0.345098f, 0.345098f, 1.0f };
 
 
float Glossiness
<
	string UIWidget = "slider";
	float UIMin = 1.0;
	float UIMax = 256.0;
	float UIStep = 1.0;
	string UIName = "Glossiness";
> = 40.0;
 
texture NormalMap
<
	string Name = "N_cobblestones_ati.dds";
	string UIName = "Normal Map";
	string ResourceType = "2D";
>;
 
sampler2D NormalMapSampler = sampler_state
{
	Texture = <NormalMap>;
	MinFilter = LINEAR;
	MagFilter = LINEAR;
	MipFilter = LINEAR;
};
 


/************** light info **************/ 

float4 light1Pos : POSITION 
< 
	string UIName = "Light 1 Position"; 
	string Object = "PointLight"; 
	string Space = "World"; 
> = {100.0f, 100.0f, 100.0f, 0.0f}; 

float4 light1Color : LIGHTCOLOR 
< 
> = { 1.0f, 1.0f, 1.0f, 1.0f}; 

//---------------------------------- 
float4x4 wvp : WorldViewProjection < string UIWidget = "None"; >;  
float4x4 worldI : WorldInverse < string UIWidget = "None"; >;  
float4x4 worldIT : WorldInverseTranspose < string UIWidget = "None"; >;  
float4x4 viewInv : ViewInverse < string UIWidget = "None"; >;  
float4x4 world : World < string UIWidget = "None"; >;  

// input from application 
	struct a2v { 
	float4 position		: POSITION; 
	float3 tangent		: TANGENT; 
	float3 binormal		: BINORMAL; 
	float3 normal		: NORMAL; 

	float2 texCoord1	: TEXCOORD1; 
	float2 texCoord		: TEXCOORD0; 

}; 

// output to fragment program 
struct v2f { 
        float4 position    		: POSITION; 
        float3 lightVec    		: TEXCOORD4; 
        float3 eyeVec	    	: TEXCOORD3; 

		float2 texCoord1		: TEXCOORD1; 
		float2 texCoord			: TEXCOORD0; 

}; 

//Ambient and Self-Illum Pass Vertex Shader
v2f av(a2v In, uniform float4 lightPosition) 
{ 
	v2f Out = (v2f)0; 
    Out.position = mul(In.position, wvp);				//transform vert position to homogeneous clip space 

	//this code was added by the texture map Node 
    Out.texCoord1 = In.texCoord1;						//pass through texture coordinates from channel 2 
	//this code was added by the texture map Node 
    Out.texCoord = In.texCoord;						//pass through texture coordinates from channel 1 

    return Out; 
} 

//Ambient and Self-Illum Pass Pixel Shader
float4 af(v2f In, uniform float4 lightColor) : COLOR 
{ 

	float4 LightMap = tex2D(LightMapSampler, In.texCoord1.xy);
	float4 DiffuseTexture = tex2D(DiffuseTextureSampler, In.texCoord.xy);
	float3 AmbientTexture = AmbientColor * DiffuseTexture.rgb;
	float3 Ambient = LightMap.rgb * AmbientTexture;
	float3 input1 = Ambient; 

	float4 ret =  float4(0,0,0,1); 
	ret = float4(input1, 1); 
	return ret; 
} 

//Diffuse and Specular Pass Vertex Shader
v2f v(a2v In, uniform float4 lightPosition) 
{ 
	v2f Out = (v2f)0; 
    Out.position = mul(In.position, wvp);				//transform vert position to homogeneous clip space 
    //this code was added by the standard material 
    float3x3 objTangentXf;								//build object to tangent space transform matrix 
    	objTangentXf[0] = In.tangent; 
    	objTangentXf[1] = -In.binormal; 
    	objTangentXf[2] = In.normal; 
    //this code was added by the standard material 
    float4 osLPos = mul(lightPosition, worldI);			//put world space light position in object space 
    float3 osLVec = osLPos.xyz - In.position.xyz;		//object space light vector 
    Out.lightVec = mul(objTangentXf, osLVec);			//tangent space light vector passed out 
    //this code was added by the standard material 
    float4 osIPos = mul(viewInv[3], worldI);			//put world space eye position in object space 
    float3 osIVec = osIPos.xyz - In.position.xyz;		//object space eye vector 
    Out.eyeVec = mul(objTangentXf, osIVec);				//tangent space eye vector passed out 

	//this code was added by the texture map Node 
    Out.texCoord = In.texCoord;						//pass through texture coordinates from channel 1 

    return Out; 
} 

//Diffuse and Specular Pass Pixel Shader
float4 f(v2f In, uniform float4 lightColor) : COLOR 
{ 
	float3 ret = float3(0,0,0); 
	float3 V = normalize(In.eyeVec);		//creating the eye vector  
	float3 L = normalize(In.lightVec);		//creating the light vector  

	float4 DiffuseTexture = tex2D(DiffuseTextureSampler, In.texCoord.xy);
	float3 Diffuse = DiffuseTexture.rgb * DiffuseColor;
	float3 input2 = Diffuse; 


	float4 SpecTexture = tex2D(SpecTextureSampler, In.texCoord.xy);
	float3 Specular = SpecTexture.rgb * SpecColor;
	float3 input3 = Specular; 


	float input5 = Glossiness; 


	float4 NormalMap = tex2D(NormalMapSampler, In.texCoord.xy);
	NormalMap = NormalMap * 2 - 1;		//expand to -1 to 1 range 
	NormalMap.rgb = normalize(NormalMap.rgb); 		//normalized the normal vector 
	float3 input8 = NormalMap.rgb; 

	float3 N = input8;						//using the Normal socket  
	float3 diffuseColor = input2;			//using the Diffuse Color socket  
	float diffuse = saturate(dot(N,L));		//calculate the diffuse  
	diffuseColor *= diffuse;				//the resulting diffuse color  
	ret += diffuseColor;					//add diffuse light to final color  
	float3 specularColor = input3;			//using the Specular Color socket 
	float glossiness = input5;				//using the Glossiness socket  
	float3 H = normalize(L + V);			//Compute the half angle  
	float NdotH = saturate(dot(N,H));		//Compute NdotH  
	specularColor *= pow(NdotH, glossiness);//Raise to glossiness power and compute final specular color  
	ret += specularColor;					//add specular light to final color  
	ret *= lightColor;						//multiply by the color of the light 
	float4 done = float4(ret, 1); 
	return done; 
} 

technique Complete 
{  
	pass ambient  
    {		 
	VertexShader = compile vs_1_1 av(light1Pos); 
	ZEnable = true; 
	ZWriteEnable = true; 
	CullMode = ccw; 
	AlphaBlendEnable = false; 
	PixelShader = compile ps_2_0 af(light1Color); 
	}  

	pass light1  
	{		 
	VertexShader = compile vs_1_1 v(light1Pos); 
	ZEnable = true; 
	ZWriteEnable = false; 
	ZFunc = LessEqual; 
	CullMode = ccw; 
	AlphaBlendEnable = true; 
	SrcBlend = One; 
	DestBlend = One; 
	PixelShader = compile ps_2_0 f(light1Color); 
	}  

}  
