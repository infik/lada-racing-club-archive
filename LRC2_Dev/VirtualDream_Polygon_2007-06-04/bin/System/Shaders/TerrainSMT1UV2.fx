// shader for render terrain

float4x4 mWVPTranspose;
float4x4 mShadowTranspose;
float4 vMainLightDir;
float4 vLightDirAmbient0;
float4 vLightDirColor0; 

struct VS_INPUT
{
	float4 pos : POSITION;
	float4 normal : NORMAL;
	float4 diffuse : COLOR;
	float2 UV0 : TEXCOORD0;
	float2 UV1 : TEXCOORD1;
};

struct VS_OUTPUT
{
	float4 pos : POSITION;
	float4 color : COLOR;
	float4 color2 : COLOR1;
	float2 UV0 : TEXCOORD0;
	float2 UV1 : TEXCOORD1;
	//float2 intense : TEXCOORD2;
	float2 ShadowTexC : TEXCOORD3;
	float4 outShadow : TEXCOORD4;
};

VS_OUTPUT vs_main(VS_INPUT input)
{
	VS_OUTPUT output;
	output.pos = mul(input.pos,mWVPTranspose);
	output.color = input.diffuse;
	output.UV0 = input.UV0;
	output.UV1 = input.UV1;

	output.outShadow = mul(input.pos,mShadowTranspose);
	
	//output.intense.x = saturate(dot(input.normal,vMainLightDir))*input.diffuse.z;
	//output.intense.y = 1.0f;
	//output.color2 = ((vLightDirAmbient0 + vLightDirColor0)*dot(input.normal,vMainLightDir))*input.diffuse.z;
	output.color2 = (vLightDirAmbient0 + vLightDirColor0*max(dot(input.normal,vMainLightDir),0))*input.diffuse.z;
	
	output.ShadowTexC = 0.5 * output.outShadow.xy / output.outShadow.w + float2( 0.5, 0.5 );
	output.ShadowTexC.y = 1.0f - output.ShadowTexC.y;
    
    	output.ShadowTexC = saturate(output.ShadowTexC);

	return output;
}
