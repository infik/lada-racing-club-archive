///
shared float4x4 WorldViewProjection:WorldViewProjection;
shared float4x4 WorldView:WorldView;
shared float4x4 WorldInverse:WorldInverse;
shared float4x4 View:View;


shared texture tex0// : DiffuseMap
<
	string UIName = "Diffuse Texture";
    string name = "S:/VirtualDream/Devel/road_brushiatka2.tga";
    string ResourceName = "S:/tmp/white.tga";
    string ResourceType = "2D";
	int Texcoord = 0;
	int MapChannel = 1;	
>;

shared texture tex1// : AMBIENT
<
	string UIName = "Lightmap Texture";
    string name = "S:/tmp/lightmap4ShadowsMap.tga";
    string ResourceName = "S:/tmp/lightmap4ShadowsMap.tga";
    string ResourceType = "2D";
	int Texcoord = 1;
	int MapChannel = 2;	
>;

sampler2D texmap_sampler = sampler_state
{
	Texture = <tex0>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

sampler2D lightmap_sampler = sampler_state
{
	Texture = <tex1>;
	MinFilter = Linear;
	MagFilter = Linear;
	MipFilter = Linear;
};

struct a2v 
{
    float4 pos		: POSITION;
	float2 uv0		: TEXCOORD0;
	float2 uv1		: TEXCOORD1;
};

struct v2f
{
    float4 hpos		: POSITION;
	float2 uv0		: TEXCOORD0;
	float2 uv1		: TEXCOORD1;
};

v2f view_space(a2v IN)
{
	v2f OUT;

	// vertex position in object space
	float4 pos=float4(IN.pos.x,IN.pos.y,IN.pos.z,1.0);

	// vertex position in clip space
	OUT.hpos=mul(pos,WorldViewProjection);
	OUT.uv0 = IN.uv0;
	OUT.uv1 = IN.uv1;

	return OUT;
}

float4 ps_simple_lmap(
	v2f IN,
	uniform sampler2D texmap,
	uniform sampler2D lightmap) : COLOR
{
	// color map
	float4 color=tex2D(texmap,IN.uv0);
	float4 light=tex2D(lightmap,IN.uv1);
	light -= 0.5;
	float4 finalcolor;
	finalcolor.xyz = color + light ;
	finalcolor.w=1.0;

	return finalcolor;
}

technique simple_lmap_technique
{
    pass p0 
    {
		CullMode = CW;
		FogEnable = false;
		AlphaBlendEnable = false;
		SrcBlend = 1;
		DestBlend = 1;
		ZEnable = true;

		AlphaOp[0] = Disable;
		Texture[0] = <tex0>;
		ColorOp[0]   = SelectArg1;
		ColorArg1[0] = Texture;
		TexCoordIndex[0] = 0;

		Texture[1] = <tex1>;
		ColorOp[1] = Modulate2x;
		ColorArg1[1] = Texture;
		TexCoordIndex[1] = 1;

//		VertexShader = compile vs_1_1 view_space();
//		PixelShader = compile ps_2_0 ps_simple_lmap(texmap_sampler, lightmap_sampler);
    }
}

