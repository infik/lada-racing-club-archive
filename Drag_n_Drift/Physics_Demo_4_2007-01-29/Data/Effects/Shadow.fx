float4x4 mWorld       : WORLD;
float4x4 mTex : TEXTURE;
float4x4 mWorldViewProj	: WORLDVIEWPROJECTION;


texture tex_shadow;


struct VS_INPUT{
    float4 Pos  : POSITION;
};

struct VS_OUTPUT{
	float4 Pos  : POSITION;
	float2 TexShadow  : TEXCOORD0;
};

VS_OUTPUT VS_11(const VS_INPUT v){   
    VS_OUTPUT Out;
	
    Out.Pos  = mul(v.Pos,mWorldViewProj); 
    
    float4 wpos = mul(v.Pos,mWorld);
    
    Out.TexShadow = mul(wpos,mTex);
    	
    return Out;
}

sampler SamplerShadow =
	sampler_state {
		Texture= <tex_shadow>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    }; 
  

float4 PS_11(float2 TexShadow  : TEXCOORD0  ) : COLOR
{
	
	float4  tex_shadow = tex2D(SamplerShadow,TexShadow);
	
	
			
	return tex_shadow;
}


technique Default
{
    pass P0
    {
    	DEPTHBIAS = -0.00003;  
    	SLOPESCALEDEPTHBIAS = -0.0001;  
        VertexShader = compile vs_1_1 VS_11();
        PixelShader  = compile ps_1_1 PS_11();
        
    }  
}



