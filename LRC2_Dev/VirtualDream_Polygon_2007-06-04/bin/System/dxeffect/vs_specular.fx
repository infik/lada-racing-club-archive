//
string description = "Vtx Specular";

float3 ambient: Ambient
<
	string UIName = "Ambient";
	string UIWidget = "color";
> = {0.0,0.0,0.0};

float3 diffuse: Diffuse
<
	string UIName = "Diffuse";
	string UIWidget = "color";
> = {0.0,0.0,0.0};

float3 specular: Specular
<
	string UIName = "Specular";
	string UIWidget = "color";
> = {0.75,0.75,0.75};

float shine
<
    string UIName = "Shine";
	string UIWidget = "slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 2048.0f;
> = 8.0;

float3 lightpos : POSITION
<
	string UIName="Light Position";
> = { 50.0, 50.0, -25.0 };

shared float4x4 WorldViewProjection:WorldViewProjection;
shared float4x4 WorldView:WorldView;
shared float4x4 WorldInverse:WorldInverse;
shared float4x4 View:View;

shared texture tex0 : TEX0
<
    string ResourceName = "Dirt2.tga";
    string ResourceType = "2D";
>;

sampler2D texmap_sampler = sampler_state
{
	Texture = <tex0>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct a2v 
{
    float4 pos		: POSITION;
    float3 normal	: NORMAL;
    float2 txcoord	: TEXCOORD0;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 satcolor	: COLOR0;
    float2 txcoord	: TEXCOORD0;
};

v2f view_space(a2v IN)
{
	v2f OUT;

	// vertex position in object space
	float4 pos=float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);

	// vertex position in view space (with model transformations)
	float4 vpos=mul(pos,WorldView);

	// light position in view space
	float4 lpos=mul(lightpos,View);

	float4 norm = float4(IN.normal.x, IN.normal.y, IN.normal.z, 0);
	norm = mul (WorldView, norm);

	// view and light directions
	float3 v = normalize(vpos);
	float3 l = normalize(lpos-vpos);

	// compute diffuse and specular terms
	float diff=saturate(dot(l,norm.xyz));
	float spec=saturate(dot(normalize(l-v),norm.xyz));

	// compute final color
	OUT.satcolor.xyz=ambient+diffuse*diff+specular*pow(spec,shine);
	OUT.satcolor.w=1.0;

	// vertex position in clip space
	OUT.hpos=mul(pos,WorldViewProjection);

	OUT.txcoord=IN.txcoord;

	return OUT;
}

float4 ps_specular(
	v2f IN,
	uniform sampler2D texmap
	) : COLOR
{
	float2 uv=IN.txcoord;
	
	// color map
	float4 color=tex2D(texmap,uv);

	return saturate (color + IN.satcolor);
}

technique normal_map_technique
{
    pass p0 
    {
		VertexShader = compile vs_1_1 view_space();
		PixelShader  = compile ps_2_0 ps_specular(texmap_sampler);
    }
}

