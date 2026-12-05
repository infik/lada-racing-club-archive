
string description = "Relief Mapping by Fabio Policarpo";

float tile
<
	string UIName = "Tile Factor";
	string UIWidget = "slider";
	float UIMin = 1.0;
	float UIStep = 1.0;
	float UIMax = 32.0;
> = 1;

float depth
<
	string UIName = "Depth Factor";
	string UIWidget = "slider";
	float UIMin = 0.0f;
	float UIStep = 0.01f;
	float UIMax = 0.3f;
> = 0.2;

float3 ambient
<
	string UIName = "Ambient";
	string UIWidget = "color";
> = {0.2,0.2,0.2};

float3 diffuse
<
	string UIName = "Diffuse";
	string UIWidget = "color";
> = {1,1,1};

float3 specular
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
> = { 50.0, 50.0, -25.0 };

shared float4x4 WorldViewProjection:WorldViewProjection;
shared float4x4 WorldView:WorldView;
shared float4x4 WorldInverse:WorldInverse;
shared float4x4 View:View;

shared texture tex0 : DIFFUSE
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
    float4 color	: COLOR0;
    float3 normal	: NORMAL;
    float2 txcoord	: TEXCOORD0;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
    float3 vpos		: TEXCOORD1;
    float3 normal	: TEXCOORD4;
	float4 lightpos	: TEXCOORD5;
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

	// tangent space vectors in view space (with model transformations)
	OUT.normal=mul(IN.normal,WorldViewrot);
	
	// copy color and texture coordinates
	OUT.color=IN.color;
	OUT.txcoord=IN.txcoord;

	return OUT;
}

float4 ps_specular(
	v2f IN,
	uniform sampler2D texmap,
	) : COLOR
{
	float2 uv=IN.txcoord*tile;
	float4 normal=tex2D(reliefmap,uv);
	normal.xyz-=0.5; 
	
	// transform normal to world space
	normal.xyz=normalize(normal.x*IN.tangent-normal.y*IN.binormal+normal.z*IN.normal);

	
	// view and light directions
	float3 v = normalize(IN.vpos);
	float3 l = normalize(IN.lightpos.xyz-IN.vpos);

	// color map
	float4 color=tex2D(texmap,uv);


	// compute diffuse and specular terms
	float att=saturate(dot(l,IN.normal.xyz));
	float diff=saturate(dot(l,normal.xyz));
	float spec=saturate(dot(normalize(l-v),normal.xyz));

	// compute final color
	float4 finalcolor;
	finalcolor.xyz=ambient*color.xyz+
		att*(color.xyz*diffuse.xyz*diff+specular.xyz*pow(spec,shine*color.w + 1)*color.w);
	finalcolor.w=1.0;

	return finalcolor;
}

technique normal_map_technique
{
    pass p0 
    {
		VertexShader = compile vs_1_1 view_space();
		PixelShader  = compile ps_2_0 ps_specular(texmap_sampler);
    }
}

