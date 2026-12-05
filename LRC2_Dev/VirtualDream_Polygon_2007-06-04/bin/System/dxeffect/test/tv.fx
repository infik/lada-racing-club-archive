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

float3 ambient: AMBIENT
<
	string UIName = "Ambient";
	string UIWidget = "color";
> = {0.35,0.35,0.35};

float3 diffuse: DIFFUSE
<
	string UIName = "Diffuse";
	string UIWidget = "color";
> = {1,1,1};

float3 specular: SPECULAR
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

shared texture tex3 : TEX3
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

sampler2D reliefmap_sampler = sampler_state
{
	Texture = <tex3>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct a2v 
{
    float4 pos		: POSITION;
    float4 color	: COLOR0;
    float3 normal	: NORMAL;
    float2 txcoord	: TEXCOORD0;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
};

v2f view_space(a2v IN)
{
	v2f OUT;

	// vertex position in object space
	float4 pos=float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);

	// vertex position in clip space
	OUT.hpos=mul(pos,WorldViewProjection);

	float3 lp = mul(WorldInverse, lightpos);
	float3 ldir = normalize(lp-IN.pos);

	OUT.color=IN.color * dot (ldir, IN.normal);
	OUT.txcoord.xy=IN.txcoord.xy;

	return OUT;
}

float4 ps_vt(
	v2f IN,
	uniform sampler2D texmap
	) : COLOR
{
	float4 color=tex2D(texmap,IN.txcoord);

//	float diff=saturate(dot(l,normal.xyz));
//	float spec=saturate(dot(normalize(l-v),normal.xyz));

	float4 finalcolor;
	// compute final color
	finalcolor.xyz=
ambient*color +
	color * IN.color;
//lmap
//color.xyz
//color_blend
//ambient*color.xyz+
//	color.xyz*diffuse.xyz*diff*lmap
// +specular.xyz*pow(spec,shine);
// + specular.xyz*pow(spec,shine*color.w + 1)*color.w
;
//	color.xyz * lmap;
//		att*(color.xyz*diffuse.xyz*lmap*diff+specular.xyz*pow(spec,shine*color.w + 1)*color.w);
	finalcolor.w=1.0;

	return finalcolor;
}

technique vtx_diffuse_technique
{
    pass p0 
    {
		VertexShader = compile vs_1_1 view_space();
		PixelShader  = compile ps_2_0 ps_vt(texmap_sampler);
    }
}

