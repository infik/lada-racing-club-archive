//
string description = "Relief Mapping by Fabio Policarpo";

float depth
<
	string UIName = "Depth Factor";
	string UIWidget = "slider";
	float UIMin = 0.0f;
	float UIStep = 0.01f;
	float UIMax = 0.3f;
> = 0.2;

float heightScale
<
	string UIName = "HeightScale";
	string UIWidget = "slider";
	float UIMin = -1.0f;
	float UIStep = 0.01f;
	float UIMax = 1.0f;
> = 0.06;

float3 ambient : AMBIENT
<
	string UIName = "Ambient";
	string UIWidget = "color";
> = {0.2,0.2,0.2};

float3 diffuse : DIFFUSE
<
	string UIName = "Diffuse";
	string UIWidget = "color";
> = {1,1,1};

float3 specular : SPECULAR
<
	string UIName = "Specular";
	string UIWidget = "color";
> = {1,1,1};//{0.75,0.75,0.75};

float shine
<
    string UIName = "Shine";
	string UIWidget = "slider";
	float UIMin = 8.0f;
	float UIStep = 8;
	float UIMax = 2048.0f;
> = 2048.0;

float3 lightpos : POSITION
<
	string UIName="Light Position";
> = { 0.0, 0.0, 0.0 };

shared float4x4 WorldViewProjection:WorldViewProjection;
shared float4x4 WorldView:WorldView;
shared float4x4 WorldInverse:WorldInverse;
shared float4x4 View:View;

shared texture tex0 : TEX0
<
    string ResourceName = "Dirt2.tga";
    string ResourceType = "2D";
>;                    

shared texture tex1 : TEX1
<
    string ResourceName = "Dirt2.tga";
    string ResourceType = "2D";
>;                    


shared texture tex2 : TEX2
<
    string ResourceName = "Dirt2_normal_map.tga";
    string ResourceType = "2D";
>;

sampler2D texmap_sampler = sampler_state
{
	Texture = <tex0>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D texmap2_sampler = sampler_state
{
	Texture = <tex1>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D lightmap_sampler = sampler_state
{
	Texture = <tex2>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct a2v 
{
    float4 pos		: POSITION;
    float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
    float2 txcoord_lm	: TEXCOORD2;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
    float2 txcoord_lm	: TEXCOORD1;
};

v2f view_space(a2v IN)
{
	v2f OUT;

	// vertex position in object space
	float4 pos=float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);

	// vertex position in clip space
	OUT.hpos=mul(pos,WorldViewProjection);

	OUT.color=IN.color;
	OUT.txcoord.xy=IN.txcoord.xy;
	OUT.txcoord_lm.xy = IN.txcoord_lm.xy;

	return OUT;
}

float4 normal_map(
	v2f IN,
	uniform sampler2D texmap,
	uniform sampler2D texmap2,
	uniform sampler2D lightmap
	) : COLOR
{
	float2 uv=IN.txcoord;

	float4 lmap = tex2D(lightmap, IN.txcoord_lm)*2;// - 0.5;

	// color map
	float4 color=tex2D(texmap,uv);
	float4 color2=tex2D(texmap2,uv);
	float4 color_blend=IN.color.w;

	color = color2 * color_blend + color*(1-color_blend);

	float4 finalcolor;
	// compute final color
	finalcolor.xyz=
//lmap
//color.xyz
//color_blend
//ambient*color.xyz+
	color.xyz*lmap
// +specular.xyz*pow(spec,shine);
// + specular.xyz*pow(spec,shine*color.w + 1)*color.w
;
//	color.xyz * lmap;
//		att*(color.xyz*diffuse.xyz*lmap*diff+specular.xyz*pow(spec,shine*color.w + 1)*color.w);
	finalcolor.w=1.0;

	return finalcolor;
}

technique normal_map_technique
{
    pass p0 
    {
		VertexShader = compile vs_1_1 view_space();
		PixelShader  = compile ps_2_0 normal_map(texmap_sampler,texmap2_sampler,lightmap_sampler);
    }
}

