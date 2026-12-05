//
string description = "Basic Vertex Lighting with a Texture";

//------------------------------------
float4x4 modelviewproj : WorldViewProjection;
float4x4 inv_modelview : ViewInverse;
float4x4 WorldIT : WorldInverseTranspose;
float4x4 WorldI : WorldInverse;
float4x4 world : World;

float4 LightPos : Position
<
    string Object = "PointLight";
    string Space = "World";
> = {100.0f, 100.0f, -100.0f, 0.0f};

texture tex0 : TEX0
<
	string ResourceName = "default_color.dds";
>;

texture tex1 : TEX1
<
	string ResourceName = "default_color.dds";
>;

texture tex2 : TEX2
<
	string ResourceName = "default_reflection.dds";
	string ResourceType = "Cube";
>;

samplerCUBE environmentMapSampler = sampler_state
{
	Texture = <tex2>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

float reflectStrength
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1.0;
    float UIStep = 0.01;
    string UIName =  "Reflection";
> = 0.3;

float LayersDist
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 0.1;
    float UIStep = 0.005;
    string UIName =  "LayersDist";
> = 0.005;

float ShadowScaler
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1.0;
    float UIStep = 0.1;
    string UIName =  "ShadowScaler";
> = 0.0;

float AlphaStep
<
    string UIWidget = "slider";
    float UIMin = 0.0;
    float UIMax = 1.0;
    float UIStep = 0.1;
    string UIName =  "AlphaStep";
> = 0.2;

//------------------------------------
struct vertexInput {
	float4 position  : POSITION;
	float3 normal    : NORMAL;
	float2 texcoord1 : TEXCOORD0;
	float3 tangent   : TANGENT0;
	float3 binormal  : BINORMAL0;
};

struct vertexOutput 
{
	float4 position  : POSITION;
	float2 texcoord1 : TEXCOORD0;
	float2 texcoord2 : TEXCOORD1;
	float2 texcoord3 : TEXCOORD2;
    float3 WorldNormal	: TEXCOORD3;
    float3 WorldView	: TEXCOORD4;
};

struct vertexOutput_NoReflection 
{
	float4 position  : POSITION;
	float2 texcoord1 : TEXCOORD0;
	float2 texcoord2 : TEXCOORD1;
	float2 texcoord3 : TEXCOORD2;
};


//------------------------------------
vertexOutput VS_TransformAndTexture(vertexInput IN) 
{
    vertexOutput OUT;
    
	//transform the eye and light positions from world space 
	//into object space
	float3 eyepos_os   = mul(inv_modelview[3], WorldI); //mul(float4(0, 0, 0, 1), inv_modelview);
	float3 lightpos_os = mul(LightPos, WorldI);
	float3 eyevec_os   = normalize(eyepos_os - IN.position.xyz); //vector from eye to vertex
	
	//matrix for transforming vectors form object space to tangent space
	float3x3 tbn = float3x3(IN.tangent, IN.normal, IN.binormal);
//	tbn[0] = IN.normal;
//	float3 xxx = float3(IN.normal.y, IN.normal.z, -IN.normal.x);
//	xxx = cross (IN.normal, xxx);
//	tbn[2] = normalize (xxx);
//	tbn[1] = cross (IN.normal, tbn[2]);

//	tbn[0] = WorldI[0].xyz;
//	tbn[1] = WorldI[1].xyz;
//	tbn[2] = WorldI[2].xyz;
	
	tbn = transpose(tbn);
	
	float3   eyevec_ts = mul(eyevec_os, tbn); //eye vector in tangent space
	
	float t = -LayersDist / eyevec_ts.y;
	
	float3 p_os = IN.position + t * eyevec_os; //intersection point with bottom layer
	float3 lightvec_os = normalize(p_os - lightpos_os);   //light vector in object space
	float3 lightvec_ts = mul(lightvec_os, tbn);     //light vector in tangent space
	float  s = LayersDist / lightvec_ts.y;
	
	OUT.position    = mul(IN.position, modelviewproj);
	
	OUT.texcoord1   = IN.texcoord1;

	OUT.texcoord2.x = IN.texcoord1.x + t * eyevec_ts.x;
	OUT.texcoord2.y = IN.texcoord1.y + t * eyevec_ts.z;
	
	OUT.texcoord3.x = OUT.texcoord2.x + s * lightvec_ts.x;
	OUT.texcoord3.y = OUT.texcoord2.y + s * lightvec_ts.z;
	
    float3 normal = normalize(IN.normal);
    OUT.WorldNormal = mul(normal, (float3x3) WorldIT);
    float3 Pw = mul(IN.position, world).xyz;
    OUT.WorldView = inv_modelview[3].xyz - Pw;
	
    return OUT;
}


//------------------------------------
vertexOutput_NoReflection VS_TransformAndTexture_NoReflection(vertexInput IN) 
{
    vertexOutput_NoReflection OUT;
    
	//transform the eye and light positions from world space 
	//into object space
	float3 eyepos_os   = mul(inv_modelview[3], WorldI); //mul(float4(0, 0, 0, 1), inv_modelview);
	float3 lightpos_os = mul(LightPos, WorldI);
	float3 eyevec_os   = normalize(eyepos_os - IN.position.xyz); //vector from eye to vertex
	
	//matrix for transforming vectors form object space to tangent space
	float3x3 tbn = float3x3(IN.tangent, IN.normal, IN.binormal);
	
	tbn = transpose(tbn);
	
	float3   eyevec_ts = mul(eyevec_os, tbn); //eye vector in tangent space
	
	float t = -LayersDist / eyevec_ts.y;
	
	float3 p_os = IN.position + t * eyevec_os; //intersection point with bottom layer
	float3 lightvec_os = normalize(p_os - lightpos_os);   //light vector in object space
	float3 lightvec_ts = mul(lightvec_os, tbn);     //light vector in tangent space
	float  s = LayersDist / lightvec_ts.y;
	
	OUT.position    = mul(IN.position, modelviewproj);
	
	OUT.texcoord1   = IN.texcoord1;

	OUT.texcoord2.x = IN.texcoord1.x + t * eyevec_ts.x;
	OUT.texcoord2.y = IN.texcoord1.y + t * eyevec_ts.z;
	
	OUT.texcoord3.x = OUT.texcoord2.x + s * lightvec_ts.x;
	OUT.texcoord3.y = OUT.texcoord2.y + s * lightvec_ts.z;
	
    return OUT;
}

//------------------------------------
sampler TextureBack = sampler_state 
{
    texture = <tex0>;
    MIPFILTER = LINEAR;
    MINFILTER = LINEAR;
    MAGFILTER = LINEAR;
};
sampler TextureWall = sampler_state 
{
    texture = <tex1>;
    MIPFILTER = LINEAR;
    MINFILTER = LINEAR;
    MAGFILTER = LINEAR;
};

float3 expand(float3 v)
{
	return float3(
		2*v.x - 1,
		2*v.y - 1,
		2*v.z - 1);
}

//-----------------------------------
float4 PS_Textured( vertexOutput IN): COLOR
{
    half3 N = normalize(IN.WorldNormal);
    float3 V = normalize(IN.WorldView);
    
 	// reflection
    half3 R = reflect(-V, N);
    half4 reflColor = texCUBE(environmentMapSampler, R);

	///
	
	float3 result;
	float4 tx2 = tex2D(TextureBack, IN.texcoord2.xy);
	float4 tx4 = tex2D(TextureWall, IN.texcoord1.xy);

	float3 normal = expand(tx4);

	result = lerp(tx2.xyz, normal, tx4.w);	
	
//	return tex2D(TextureBack, IN.texcoord1.xy);

	return lerp(float4(result.xyz, 0), reflColor, reflectStrength*(1-tx4.w));
}

//-----------------------------------
float4 PS_TexturedShadow( vertexOutput IN): COLOR
{
    half3 N = normalize(IN.WorldNormal);
    float3 V = normalize(IN.WorldView);
    
 	// reflection
    half3 R = reflect(-V, N);
    half4 reflColor = texCUBE(environmentMapSampler, R);

	///
	
	float3 result;
	float4 tx1 = tex2D(TextureBack, IN.texcoord1.xy);
	float4 tx2 = tex2D(TextureBack, IN.texcoord2.xy); 
	float4 tx3 = tex2D(TextureBack, IN.texcoord3.xy);
	float4 tx4 = tex2D(TextureBack, IN.texcoord1.xy);

	float3 normal = expand(tx4);

#if 0 // color shadow
	float3 filtered_light_color = ShadowScaler + (1-tx3.w) * tx3.xyz;
#else	
	float3 filtered_light_color = 1;
	if (tx3.w > AlphaStep)
	{
		filtered_light_color = ShadowScaler;// + (1-tx3.w);
	}
#endif

	float3 color2 = /*tx2.xyz; */ filtered_light_color;
	float3 color1 = lerp(tx2.xyz, normal, tx4.w);
	
	result = lerp(color2 * color1, color1, tx4.w);
	
	float4 outt;
	outt.xyz = color2;
	outt.w = 1;
	return outt;
	///

	return lerp(float4(result.xyz, 0), reflColor, reflectStrength*(1-tx4.w));
}

//-----------------------------------
float4 PS_TexturedShadow_NoReflection( vertexOutput IN): COLOR
{
	float3 result;
	float4 tx1 = tex2D(TextureBack, IN.texcoord1.xy);
	float4 tx2 = tex2D(TextureBack, IN.texcoord2.xy); 
	float4 tx3 = tex2D(TextureWall, IN.texcoord3.xy);
	float4 tx4 = tex2D(TextureWall, IN.texcoord1.xy);

	float3 normal = expand(tx4);

#if 0 // color shadow
	float3 filtered_light_color = ShadowScaler + (1-tx3.w) * tx3.xyz;
#else	
	float3 filtered_light_color = 1;
	if (tx3.w > AlphaStep)
	{
		filtered_light_color = ShadowScaler;// + (1-tx3.w);
	}
#endif	
		
	float3 color2 = /*tx2.xyz */ filtered_light_color;
	float3 color1 = lerp(tx2.xyz, normal, tx4.w);
	
	result = lerp(color2 * color1, color1, tx4.w);
	
	///

	return float4(result.xyz, 0); 			
}

//-----------------------------------
/*
technique textured
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_TransformAndTexture();
		PixelShader  = compile ps_2_0 PS_Textured();
    }
}
*/

technique texturedShadow
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_TransformAndTexture();
		PixelShader  = compile ps_2_0 PS_TexturedShadow();
    }
}
/*
technique texturedShadow_NoReflection
{
    pass p0 
    {		
		VertexShader = compile vs_1_1 VS_TransformAndTexture_NoReflection();
		PixelShader  = compile ps_2_0 PS_TexturedShadow_NoReflection();
    }
}
*/