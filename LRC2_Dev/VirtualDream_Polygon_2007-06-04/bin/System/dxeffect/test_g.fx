shared texture tex0 : TEX0;
shared texture tex1 : TEX1;
shared texture tex2 : TEX2;
shared texture tex3 : TEX3;

float4x4 WorldViewProjection : WorldViewProjection;


struct a2v 
{
    float4 pos		: POSITION;
    float4 color	: COLOR0;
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

	// copy color and texture coordinates
	OUT.color=IN.color;
	OUT.txcoord=IN.txcoord;

	return OUT;
}


technique test_technique
{
	pass p0
	{
		AlphaBlendEnable	=	true;
		SrcBlend	=	one;
		DestBlend	=	one;
		
//		fillmode = wireframe;
		
		VertexShader = compile vs_1_1 view_space();
		Texture[0] = <tex0>;
	}
}