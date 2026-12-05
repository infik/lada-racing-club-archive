float4x4 mView       : VIEW;
float4x4 mWorld       : WORLD;
float4x4 mProjection : PROJECTION;
float4x4 mWorldViewProj	: WORLDVIEWPROJECTION;

float4 eye;

float4 ambient; 
float3 light_dir_neg;
float4 light_color;
float4 color_key = float4(1.2,1.2,0.9,1);
float4 color_key2 = float4(1,1,1,1);

texture tex_diffuse;
texture tex_bump;
texture tex_specular;
texture tex_cube;


float4 fog_params = float4(0,500,500,0);


struct VS_INPUT{
    float4 Pos  : POSITION;
    float3 Norm : NORMAL; 
    float2 Tex0  : TEXCOORD0;
};

struct VS_OUTPUT{
	float fog :FOG;
	float4 Pos  : POSITION;
    //float4 Col : COLOR0;
    float2 Tex0  : TEXCOORD0;//diffuse 
    float2 Tex1  : TEXCOORD1;//and specular map
    float3 normal  : TEXCOORD2;//normal
    float3 ViewVec : TEXCOORD3;
};

VS_OUTPUT VS_20(const VS_INPUT v){   
    VS_OUTPUT Out;
	
    Out.Pos  = mul(v.Pos,mWorldViewProj); 
    float3 wpos =  mul(v.Pos,mWorld); 
         
    //diffuse and specular
    Out.Tex0 = v.Tex0;
    Out.Tex1 = v.Tex0;
	Out.normal = mul(v.Norm,mWorld);    
	float3 view = (wpos - eye);
	Out.ViewVec = view; 
	
	Out.fog = 1-saturate((length(view)-fog_params.x)/fog_params.z);

    return Out;
}

sampler Sampler0 =
	sampler_state {
		Texture= <tex_diffuse>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };
sampler Sampler1 =
	sampler_state {
		Texture= <tex_specular>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };
sampler Sampler2 =
    sampler_state {
		Texture= <tex_cube>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };

sampler Sampler3 =
	sampler_state {
		Texture= <tex_bump>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    }; 
 


float4 PS_20(
	//float4 Col : COLOR0,
    float2 Tex0  : TEXCOORD0,//diff
    float2 Tex1  : TEXCOORD1,//spec
    float3 normal  : TEXCOORD2,
    float3 ViewVec  : TEXCOORD3,
    uniform bool use_bump
    ) : COLOR
{

	float4  tex_diffuse = tex2D(Sampler0, Tex0);
	tex_diffuse.rgb*=1.5;	
	
	float  tex_spec_val = tex2D(Sampler1, Tex1);
	
	float  tex_bump = tex2D(Sampler3, Tex0*64);
	tex_spec_val*=tex_bump;
	
	//float4  tex_ = tex2D(Sampler0, Tex0);
	normal = /*normalize*/(normal);
	
	float dp;
	float atten;
	
	dp = saturate(dot(light_dir_neg,normal) + 0.2);
	
	
	float4 diffuse = light_color*(dp); 
		
	float3 reflect_vec=reflect(normalize(ViewVec),normal);
		
	float4 cube_col = texCUBE(Sampler2,reflect_vec);
	
	float4 specular = (cube_col)/**color_key*/;
	//specular+=color_key*0.2;
	float spec_val = (pow(saturate(dot(reflect_vec,light_dir_neg)),64));
	float4 specular2 = light_color*spec_val;
	specular = pow(specular + specular2,2);
	specular*=tex_spec_val;
	
	float4 col = (ambient +  diffuse)*tex_diffuse;
	col+=specular;
	//col = saturate(col);
	col.w = tex_diffuse.w;
	
	
	
	return col;
}



PixelShader ps[1] = {
	compile ps_2_0 PS_20(0),
	
};


bool use_bump=0;

technique PS_20
{
    pass P0
    {
    	    
        VertexShader = compile vs_1_1 VS_20();
        PixelShader  = (ps[use_bump]);
    }  
}


technique FF
{
    pass P0
    {
    	    
         // Set up texture stage 0
        Texture[0] = <tex_diffuse>; // Use the texture parameter defined above
        ColorOp[0] = Modulate;
        ColorArg1[0] = Texture;
        ColorArg2[0] = Diffuse;
        
        AlphaOp[0] = Modulate;
        AlphaArg1[0] = Texture;
        AlphaArg2[0] = Diffuse;
        
        MinFilter[0] = Linear;
        MagFilter[0] = Linear;
        MipFilter[0] = Linear;
    }  
}



