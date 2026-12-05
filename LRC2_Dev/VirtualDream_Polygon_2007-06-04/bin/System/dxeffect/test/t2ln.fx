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

shared texture tex3 : NORMAL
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
    float2 txcoord_lm	: TEXCOORD2;
    float3 tangent	: TANGENT0;
    float3 binormal	: BINORMAL0;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
    float2 txcoord_lm	: TEXCOORD1;
    float3 vpos		: TEXCOORD2;
    float3 tangent	: TEXCOORD3;
    float3 binormal	: TEXCOORD4;
    float3 normal	: TEXCOORD5;
	float4 lightpos	: TEXCOORD6;
};

v2f view_space(a2v IN)
{
	v2f OUT;

	// vertex position in object space
	float4 pos=float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);

	// compute WorldView rotation only part
	float3x3 WorldViewrot;
	WorldViewrot[0]=WorldView[0].xyz;
	WorldViewrot[1]=WorldView[1].xyz;
	WorldViewrot[2]=WorldView[2].xyz;

	// vertex position in clip space
	OUT.hpos=mul(pos,WorldViewProjection);

	// vertex position in view space (with model transformations)
	OUT.vpos=mul(pos,WorldView).xyz;

	// light position in view space
	float4 lp=float4(lightpos.x,lightpos.y,lightpos.z,1);
	OUT.lightpos=mul(lp,View);

	float3 tang = float3(-IN.normal.z,IN.normal.x,IN.normal.y);

	tang = cross (IN.normal, tang);
	tang = normalize (cross (IN.normal, tang));
	float3 bin = cross (tang, IN.normal);

	// tangent space vectors in view space (with model transformations)
	OUT.tangent=mul(tang,WorldViewrot);
	OUT.binormal=mul(bin,WorldViewrot);
	OUT.normal=mul(IN.normal,WorldViewrot);
	
	// copy color and texture coordinates
	OUT.color=IN.color;
	OUT.txcoord.xy=IN.txcoord.xy;
	OUT.txcoord_lm.xy = IN.txcoord_lm.xy;

	return OUT;
}

float4 normal_map(
	v2f IN,
	uniform sampler2D texmap,
	uniform sampler2D texmap2,
	uniform sampler2D lightmap,
	uniform sampler2D reliefmap) : COLOR
{
	float2 uv=IN.txcoord;
	float4 normal=tex2D(reliefmap,uv);
	normal.xyz-=0.5; 
	
	// transform normal to world space
	normal.xyz=normalize(normal.x*IN.tangent-normal.y*IN.binormal+normal.z*IN.normal);

	
	// view and light directions
	float3 v = normalize(IN.vpos);
	float3 l = normalize(IN.lightpos.xyz-IN.vpos);

	float4 lmap = tex2D(lightmap, IN.txcoord_lm)*2;// - 0.5;

	// color map
	float4 color=tex2D(texmap,uv);
	float4 color2=tex2D(texmap2,uv);
	float4 color_blend=IN.color.w;

	color = color2 * color_blend + color*(1-color_blend);

	// compute diffuse and specular terms
//	float att=saturate(dot(l,IN.normal.xyz));
	float diff=saturate(dot(l,normal.xyz));
	float spec=saturate(dot(normalize(l-v),normal.xyz));

	float4 finalcolor;
	// compute final color
	finalcolor.xyz=
//lmap
//color.xyz
//color_blend
//ambient*color.xyz+
	color.xyz*diffuse.xyz*diff*lmap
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
		PixelShader  = compile ps_2_0 normal_map(texmap_sampler,texmap2_sampler,lightmap_sampler,reliefmap_sampler);
    }
}

