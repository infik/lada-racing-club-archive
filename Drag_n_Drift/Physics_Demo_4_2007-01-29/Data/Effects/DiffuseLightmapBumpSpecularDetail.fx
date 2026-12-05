float4x4 mView       : VIEW;
float4x4 mProjection : PROJECTION;
float4x4 mWorldViewProj	: WORLDVIEWPROJECTION;

float4 model_eye;
float4 cam_dir;

float4 ambient; 
float4 light_dir_neg;
float4 light_color;

float specular_level;



texture tex_diffuse;
texture tex_lightmap;
texture tex_bump;
texture tex_detail;


struct VS_INPUT{
    float4 Pos  : POSITION;
    float3 Norm : NORMAL; 
    //float4 Col : COLOR0;
    float2 Tex0  : TEXCOORD0;
    float2 Tex1  : TEXCOORD1;
    float3 Tan  : TANGENT;
};

struct VS_OUTPUT{
	float4 Pos  : POSITION;
    //float4 Col : COLOR0;
    float2 Tex0  : TEXCOORD0;
    float2 TexLM  : TEXCOORD5;
    float2 Tex1  : TEXCOORD1;
    float2 Tex2  : TEXCOORD4;
    float3 ViewVec : TEXCOORD2;
    float3 LightDirNeg : TEXCOORD3;
   
};

VS_OUTPUT VS_20(const VS_INPUT v){   
    VS_OUTPUT Out;
	
    Out.Pos  = mul(v.Pos,mWorldViewProj); 
    
    
    
    float3 Binorm = cross(v.Norm,v.Tan);
    
    float3 ViewVec_world = v.Pos - model_eye; 
    float3 ViewVec; 
    ViewVec.x = dot(v.Tan,ViewVec_world);
    ViewVec.y = dot(Binorm,ViewVec_world);
    ViewVec.z = dot(v.Norm,ViewVec_world);
    
    float3 LightDirNeg; 
    LightDirNeg.x = dot(v.Tan,light_dir_neg);
    LightDirNeg.y = dot(Binorm,light_dir_neg);
    LightDirNeg.z = dot(v.Norm,light_dir_neg);
    
          
   
   
    //diffuse
    Out.Tex0 = v.Tex0;
    
     //lightmap
    Out.TexLM = v.Tex1;
   
    //detail
    Out.Tex1 = v.Tex0*6;
    //bump
    Out.Tex2 = v.Tex0*1;
    
	Out.ViewVec = ViewVec;  
	//вектор на источник
	Out.LightDirNeg =  LightDirNeg;


    return Out;
}

sampler Sampler0 =
	sampler_state {
		Texture= <tex_diffuse>;
		minfilter = anisotropic;
		magfilter = anisotropic;
		maxanisotropy = 16;

		mipfilter = linear;
    };
sampler Sampler1 =
	sampler_state {
		Texture= <tex_bump>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };
sampler Sampler2 =
    sampler_state {
		Texture= <tex_detail>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };

sampler Sampler3 =
    sampler_state {
		Texture= <tex_lightmap>;
		minfilter = none;
		magfilter = linear;
		mipfilter = none;
    };    
  



float4 PS_20(
	//float4 Col : COLOR0,
    float2 Tex0  : TEXCOORD0,
    float2 TexLM  : TEXCOORD5,
    float2 Tex1  : TEXCOORD1,
    float2 Tex2  : TEXCOORD4,
    float3 ViewVec  : TEXCOORD2,
    float3 LightDirNeg  : TEXCOORD3,
    uniform bool use_bump,uniform bool use_detail
    ) : COLOR
{

	float3 bump_norm;
	
	float4  tex_diffuse = tex2D(Sampler0, Tex0);
	float4  tex_lm = tex2D(Sampler3, TexLM);

	
	if(use_detail){
		float4  tex_detail = tex2D(Sampler2, Tex1);
		tex_diffuse.rgb*=tex_detail.rgb;
	}
	
	
	
	
	if(!use_bump){
		float3 Norm = float3(0,0,1);
		bump_norm  = Norm; 
	}else{
		float4  col_bump = tex2D(Sampler1, Tex2);
		bump_norm = col_bump*2 - 1; 
		
		//bump_norm.z*=0.5;
		//bump_norm = normalize(bump_norm);
	}
	
	
	float4 diffuse; 
	float4 specular;
	
	
	float3 light_dir = LightDirNeg;
		
	float dp;
	float atten;
	
	{
		dp = dot(light_dir,bump_norm);
		dp = (dp > 0 ? dp : 0);
		
		//atten*=atten;
    
		diffuse = light_color*(dp); 
			
		
		float3 reflect_vec=reflect(normalize(ViewVec),bump_norm);
		dp = dot(reflect_vec,light_dir);
		dp = (dp > 0 ? dp : 0);
		
		//float3 half_vec = normalize(light_dir - normalize(ViewVec)); 
		//float sdp = dot(half_vec,bump_norm);
		//dp = (dp > 0 ? dp : 0);
		
	    dp*=dp;//2
	    //dp*=dp;//4
	    //dp*=dp;//8
	    
	   
	    float  col_00 = tex2D(Sampler1, Tex2);
	    specular = light_color*(dp*col_00); 
		//specular = light_color*(dp*specular_level); 
    
	}
			
	
		
		
	
	float4 col = (tex_diffuse*tex_lm);
	col+=specular;
	
	col.w = tex_diffuse.w;
	
	//col*=Col;
	
	//float4 col;
	//col = float4(1,1,1,1);
	return col;
}



PixelShader ps[4] = {
	compile ps_2_0 PS_20(0,0),
	compile ps_2_0 PS_20(0,1),
	compile ps_2_0 PS_20(1,0),
	compile ps_2_0 PS_20(1,1),
};


bool use_bump=0;
bool use_detail=0;

technique Default
{
    pass P0
    {
    	    
        VertexShader = compile vs_1_1 VS_20();
        PixelShader  = (ps[use_bump*2 + use_detail]);
    }  
}



