//
string description = "";

shared float4x4 WorldViewProjection:WorldViewProjection;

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

struct a2v 
{
    float4 pos		: POSITION;
    float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
//    float2 txcoord_lm	: TEXCOORD2;
};

struct v2f
{
    float4 hpos		: POSITION;
	float4 color	: COLOR0;
    float2 txcoord	: TEXCOORD0;
//    float2 txcoord_lm	: TEXCOORD1;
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
//	OUT.txcoord_lm.xy = IN.txcoord_lm.xy;

	return OUT;
}

float4 normal_map(
	v2f IN,
	uniform sampler2D texmap,
	uniform sampler2D texmap2
//	uniform sampler2D lightmap
	) : COLOR
{
	float2 uv=IN.txcoord;

	// color map
	float4 color=tex2D(texmap,uv);
	float4 color2=tex2D(texmap2,uv);
	float4 color_blend=IN.color.w;

//	color = color2 * color_blend + color*(1-color_blend);

	float4 finalcolor;
	// compute final color
	finalcolor.xyz=
//lmap
//color.xyz
//color_blend
//ambient*color.xyz+
	color.xyz;//*lmap
// +specular.xyz*pow(spec,shine);
// + specular.xyz*pow(spec,shine*color.w + 1)*color.w
;
//	color.xyz * lmap;
//		att*(color.xyz*diffuse.xyz*lmap*diff+specular.xyz*pow(spec,shine*color.w + 1)*color.w);
	finalcolor.w=1.0;

	return color;
}

technique normal_map_technique
{
    pass p0 
    {
//		VertexShader = compile vs_1_1 view_space();
		PixelShader  = compile ps_2_0 normal_map(texmap_sampler,texmap2_sampler);//,lightmap_sampler);
    }
}

