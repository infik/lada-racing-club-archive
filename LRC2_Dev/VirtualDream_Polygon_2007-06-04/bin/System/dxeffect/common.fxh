//------------------------------------

float4x4 WORLDVIEWPROJECTION : WorldViewProjection < string UIWidget = "None"; >;
float4x4 WORLDVIEW : WorldView < string UIWidget = "None"; >;
float4x4 WORLDINVERSE : WorldInverse < string UIWidget = "None"; >;
float4x4 WORLDINVERSETRANSPOSE : WORLDIT < string UIWidget = "None"; >;
//float4x4 WORLDINVERSETRANSPOSE : WORLDINVERSETRANSPOSE < string UIWidget = "None"; >;
float4x4 VIEW : View < string UIWidget = "None"; >;

float4x4 WORLD : World < string UIWidget = "None"; >;
float4x4 ViewI : ViewInverse < string UIWidget = "None"; >;

//------------------------------------

float3x3 GetWorldViewIT()
{
	return (float3x3)WORLDVIEW; //FIXIT!!!
}

float3x3 GetWorldIT()
{
    return transpose((float3x3)WORLDINVERSE);
}

//------------------------------------

float4 VMAINLIGHTDIR : Direction
<
	string UIName = "Main Light Direction";
	string Object = "DirectionalLight";
    string Space = "World";
> = {0.0f, -1.0f, 0.0f, 0.0f};

float4 VMAINLIGHTAMBIENT : Ambient
<
    string UIName = "Main Light Ambient";
    string Object = "DirectionalLight";
> = {0.2f, 0.2f, 0.2f, 1.0f};

float4 VMAINLIGHTDIFFUSE : Diffuse
<
    string UIName = "Main Light Diffuse";
    string Object = "DirectionalLight";
> = {0.8f, 0.8f, 0.8f, 1.0f};

//------------------------------------

float3 GetDiffuse(float3 Nn, float3 Ln)
{
	float diff = max(dot(Nn, Ln), 0.0f);
	return (diff * VMAINLIGHTDIFFUSE.rgb + VMAINLIGHTAMBIENT.rgb);
}

float3 GetSpecular(float3 Nn, float3 Vn, float3 Ln, float cosPower)
{
    float3 Hn = normalize(Vn + Ln);
    //float self_shadow = (dot(Nn, Ln) > 0.0f);
    float spec = pow(max(dot(Hn, Nn), 0.0f), cosPower);
    return (spec * VMAINLIGHTDIFFUSE.rgb);
}

float GetFresnel(float ref, float v_dot_n)
{
	float fresnel = ref + (1.0 - ref) * pow(1.0 - v_dot_n, 5.0);
	return fresnel;
}

float GetFresnel(float ref, float3 Nn, float3 Vn)
{
	float v_dot_n = max(dot(Nn, Vn), 0.0f);
	return GetFresnel(ref, v_dot_n);
}

float3 GetCookTorrance(float3 Nn, float3 Vn, float3 Ln, float3 Roughness)
{
    float3 ReflVect = normalize(reflect(Ln, Nn));

	float NdotR = dot(Nn, -ReflVect);
	float Alpha = acos(NdotR);
	float C = Roughness.x;
	float m = Roughness.y;
	float3 D = C * exp(-(pow(Alpha / m, 2.0f)));
		
	float NdotV = dot(Nn, Vn);
	float VdotR = dot(Vn, ReflVect);
	float NdotL = dot(Nn, -Ln);
	float G1 = 2 * NdotR * NdotV / NdotR;
	float G2 = 2 * NdotR * NdotL / NdotR;
	float3 G = min(1.0f, max(0.0f, min(G1, G2)));
	

	float R0 = Roughness.z;
	float3 F = R0 + (1.0f - R0) * pow(1.0f - NdotL, 5.0f);

return NdotV;

    return F * D * G / (NdotL * NdotV);
}
//------------------------------------

struct vertexInputDefault {
    float3 Position	: POSITION;
    float3 Normal	: NORMAL;
    float2 UV0		: TEXCOORD0;
};

struct vertexInputTangent {
    float3 Position	: POSITION;
    float3 Normal	: NORMAL;
    float2 UV0		: TEXCOORD0;
    float3 Tangent  : TANGENT;
    float3 Binormal : BINORMAL;
    float4 Color	: COLOR;
};

//------------------------------------
float3 VS_GetViewNVL(float4 objPos, float3 objNorm, out float3 Nn, out float3 Vn, out float3 Ln)
{
	float3x3 WorldViewIT = GetWorldViewIT();

	float3 viewVertPos = mul(objPos, WORLDVIEW).xyz;
	float3 viewNormal = mul(objNorm, WorldViewIT);
	float3 viewLightDir = mul(VMAINLIGHTDIR.xyz, VIEW);
	
	Nn = normalize(viewNormal);
	Vn = normalize(-viewVertPos);
	Ln = normalize(-viewLightDir);
	
	return viewVertPos;
}

float3 VS_GetViewTBN(float4 objPos, float3 objNorm, float3 objTangent, float3 objBinormal, out float3 Tn, out float3 Bn, out float3 Nn)
{
	float3x3 WorldViewIT = GetWorldViewIT();

	float3 viewVertPos = mul(objPos, WORLDVIEW).xyz;
	
	float3 viewTangent = mul(objTangent, WorldViewIT);
	float3 viewBinormal = mul(objBinormal, WorldViewIT);
	float3 viewNormal = mul(objNorm, WorldViewIT);

	Tn = normalize(viewTangent);
	Bn = normalize(viewBinormal);
	Nn = normalize(viewNormal);

	return viewVertPos;
}

void VS_GetTangentVL(float4 objPos, float3 objNorm, float3 objTangent, float3 objBinormal, out float3 Vn, out float3 Ln)
{
	float3x3 WorldViewIT = GetWorldViewIT();

	float3 viewVertPos = mul(objPos, WORLDVIEW).xyz;
	float3 viewLightDir = mul(VMAINLIGHTDIR.xyz, VIEW);
	
	float3 viewTangent = mul(objTangent, WorldViewIT);
	float3 viewBinormal = mul(objBinormal, WorldViewIT);
	float3 viewNormal = mul(objNorm, WorldViewIT);

	float3x3 TangentMtx;
	TangentMtx[0] = normalize(viewTangent);
	TangentMtx[1] = normalize(viewBinormal);
	TangentMtx[2] = normalize(viewNormal);
	//float3x3 TangentMtx = float3x3(viewTangent, viewBinormal, viewNormal);

	Vn = normalize( mul(TangentMtx, -viewVertPos) );
	Ln = normalize( mul(TangentMtx, -viewLightDir) );
}

float3 VS_GetWorldNVunL(float4 objPos, float3 objNorm, out float3 Nn, out float3 V, out float3 Ln)
{
    float3x3 WorldIT = GetWorldIT();

	float3 worldPos = mul(objPos, WORLD).xyz;
    float3 worldNorm = mul(objNorm, WorldIT);

	Nn = normalize(worldNorm);
	V = (ViewI[3].xyz - worldPos);
	Ln = normalize(-VMAINLIGHTDIR.xyz);
	
	return worldPos;
}

float3 VS_GetWorldNVL(float4 objPos, float3 objNorm, out float3 Nn, out float3 Vn, out float3 Ln)
{
	float3 V;
	float3 worldPos = VS_GetWorldNVunL(objPos, objNorm, Nn, V, Ln);
	Vn = normalize(V);
	
	return worldPos;
}

void VS_GetWorldTB(float3 objTangent, float3 objBinormal, out float3 Tn, out float3 Bn)
{
    float3x3 WorldIT = GetWorldIT();

    float3 worldTangent = normalize( mul(objTangent, WorldIT) );
    float3 worldBinormal = normalize( mul(objBinormal, WorldIT) );
    
	Tn = normalize(worldTangent);
	Bn = normalize(worldBinormal);
}

//------------------------------------

float4 PS_MixDiffSpec(float4 baseColor, float3 diffColor, float3 specColor) : COLOR
{
	float4 finalColor;
	finalColor.rgb = diffColor * baseColor.rgb + specColor;
	finalColor.a = baseColor.a;
	return finalColor;
}

//------------------------------------
struct vertexOutput_FFP_PS1_DiffSpec {
    float4 hpos : POSITION;
    float2 uvBase : TEXCOORD0;
    float3 diffColor : COLOR0;
    float3 specColor : COLOR1;
};


float4 PS_PS1_DiffSpec(vertexOutput_FFP_PS1_DiffSpec IN, uniform sampler2D baseMap) : COLOR
{
	float4 baseColor = tex2D(baseMap, IN.uvBase);
	return PS_MixDiffSpec(baseColor, IN.diffColor, IN.specColor);
}