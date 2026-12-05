float4x4 mView       : VIEW;
float4x4 mWorld       : WORLD;
float4x4 mProjection : PROJECTION;
float4x4 mWorldViewProj	: WORLDVIEWPROJECTION;

float4 model_eye;
float4 model_light_dir_neg;

float4 ambient; 

float4 light_color = float4(0.5,0.5,0.5,1);

float2 tile_det;
float2 tile_det2;
float2 tile_spec;

float spec_pow = 8;
float diff_bright;

bool use_detail=0;
bool use_ext_lm=0;

float4 fog_params = float4(0,500,500,0);


texture tex_diffuse;
texture tex_ext_lm;
texture tex_spec;
texture tex_detail;


sampler SamplerDiff =
	sampler_state {
		Texture= <tex_diffuse>;
		minfilter = anisotropic;
		magfilter = anisotropic;
		maxanisotropy = 8;

		mipfilter = linear;
	
    };
    
    
sampler SamplerLM =
	sampler_state {
		Texture= <tex_ext_lm>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
    };
    
sampler SamplerSpec =
	sampler_state {
		Texture= <tex_spec>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
			
		
    };
sampler SamplerDetail =
    sampler_state {
		Texture= <tex_detail>;
		minfilter = linear;
		magfilter = linear;
		mipfilter = linear;
		
		//minfilter = anisotropic;
		//magfilter = anisotropic;
		//maxanisotropy = 16;
					
    };
    

struct VS_INPUT{
    float4 Pos  : POSITION;
    float3 Norm : NORMAL; 
    float2 TexDiff  : TEXCOORD0;
    float2 TexLM  : TEXCOORD1;
};

struct VS_OUTPUT_SPEC{
	float fog :FOG;
	float4 Pos  : POSITION;
	float3 Norm  : TEXCOORD0;
    float3 ViewVec  : TEXCOORD1;
    float2 TexDiff  : TEXCOORD2;
    float2 TexLM  : TEXCOORD5;
    float2 TexDetail: TEXCOORD3;
    float2 TexSpec  : TEXCOORD4;
   
};

VS_OUTPUT_SPEC VS_20(const VS_INPUT v){   
    VS_OUTPUT_SPEC Out;
	
    Out.Pos  = mul(v.Pos,mWorldViewProj); 
           
    //diffuse and specular and detail
    Out.TexLM = v.TexLM;
    Out.TexDiff = v.TexDiff;
    Out.TexDetail = v.TexDiff*tile_det;
    Out.TexSpec = v.TexDiff*tile_spec;
    
	Out.Norm = v.Norm;    
	float4 view = (v.Pos - model_eye);
	Out.fog = 1-saturate((length(view)-fog_params.x)/fog_params.z);
	Out.ViewVec = view;  
	
	
    return Out;
}

  
  
  

float4 PS_20(
	float3 Norm  : TEXCOORD0,
	float3 ViewVec  : TEXCOORD1,
    float2 TexDiff  : TEXCOORD2,
    float2 TexDetail: TEXCOORD3,
    float2 TexSpec  : TEXCOORD4,
    float2 TexLM: TEXCOORD5,
    uniform bool use_detail,
    uniform bool use_ext_lm
    ) : COLOR
{
	
	float4  tex_diffuse = tex2D(SamplerDiff, TexDiff);
	tex_diffuse*=1.5;
		
	if(use_detail){
		float4  tex_detail = tex2D(SamplerDetail, TexDetail);
		tex_diffuse.rgb*=tex_detail.rgb;
	}
	
	float4 tex_ext_lm;
	if(use_ext_lm){
		tex_ext_lm = tex2D(SamplerLM, TexLM);
		
	}
	
	//tex_diffuse.rgb*=2;
	
		
	float4 diffuse; 
	float4 specular;
			
	float dp;
		
	float3 norm = Norm;// normalize(Norm);
	
	
	/*
	float3 reflect_vec=reflect(normalize(ViewVec),norm);
	dp = dot(reflect_vec,model_light_dir_neg);
	dp = (dp > 0 ? dp : 0);
	dp*=dp;//2
	dp*=dp;//4
	dp*=dp;//8
	*/
	float3 vvnorm = normalize(ViewVec);
	
	float3 half_vec = normalize(model_light_dir_neg - vvnorm); 
	
		//dp = saturate(dot(model_light_dir_neg,norm));
	//diffuse = light_color*(dp); 
	
	//dp = pow(dot(half_vec,norm),spec_pow);

	
	float4 lt = lit(dot(model_light_dir_neg,norm),dot(half_vec,norm),spec_pow );
	diffuse  = light_color*lt.y; 
	
	
	float  col_00 = tex2D(SamplerSpec, TexSpec);
	specular = light_color*((lt.z)*col_00); 
	
	
	float4 col;
	if(use_ext_lm)
	{
		col = tex_diffuse;
	}else{
		col = (ambient +  diffuse)*(tex_diffuse);
	}

	
	col+=specular;
	
	if(use_ext_lm)
	{
		col.rgb*=tex_ext_lm.rgb;
	}
	
	col.a = tex_diffuse.a;

	return col;
}


PixelShader ps_spec[4] = {
	compile ps_2_0 PS_20(0,0),
	compile ps_2_0 PS_20(0,1),
	compile ps_2_0 PS_20(1,0),
	compile ps_2_0 PS_20(1,1),

};


technique PS_20_SPEC
{
    pass P0
    {
    	    
        VertexShader = compile vs_1_1 VS_20();
        PixelShader  = (ps_spec[use_detail*2  + use_ext_lm]);
        
    }  
}


struct VS_OUTPUT_DIFF{
	float fog:FOG;
	float4 Pos : POSITION;
	float3 Col : COLOR;
    float2 TexDiff  : TEXCOORD0;
    float2 TexDetail: TEXCOORD1;
    float2 TexSpec  : TEXCOORD2;
    float2 TexLM  : TEXCOORD3;
};

VS_OUTPUT_DIFF VS_11(const VS_INPUT v){   
    VS_OUTPUT_DIFF Out;
	
    Out.Pos  = mul(v.Pos,mWorldViewProj); 
           
    //diffuse and specular and detail
    Out.TexDiff = v.TexDiff;
    Out.TexDetail = v.TexDiff*tile_det;
    Out.TexLM = v.TexLM;
    Out.TexSpec = v.TexDiff*tile_spec;
    
	
	float dp = saturate(dot(model_light_dir_neg,v.Norm));
	
	Out.Col = (light_color*dp); 
	
	float4 view = (v.Pos - model_eye);
	Out.fog = 1-saturate((length(view)-fog_params.x)/fog_params.z);

	
	return Out;
}
 
  
  

float4 PS_11(
	float4 Col : COLOR,
    float2 TexDiff  : TEXCOORD0,
    float2 TexDetail: TEXCOORD1,
    float2 TexSpec  : TEXCOORD2,
    float2 TexLM  : TEXCOORD3,
    uniform bool use_detail,
    uniform bool use_ext_lm
    ) : COLOR
{
	
	float4  tex_diffuse = tex2D(SamplerDiff, TexDiff);
	tex_diffuse+=tex_diffuse*0.5;
		
	if(use_detail){
		float4  tex_detail = tex2D(SamplerDetail, TexDetail);
		tex_diffuse.rgb*=tex_detail.rgb;
	}
	
	if(use_ext_lm){
		float4 tex_ext_lm = tex2D(SamplerLM, TexLM);
		tex_diffuse.rgb*=tex_ext_lm.rgb;
	}
	
	
			
	float4 col;
	if(use_ext_lm)
	{
		col = tex_diffuse;
	}else{
		col  = (ambient + Col)*tex_diffuse;
	}
	
	//col.rgb*=2;	
	col.a = tex_diffuse.a;

	return col;
}



PixelShader ps_diff[4] = {
	compile ps_1_1 PS_11(0,0),
	compile ps_1_1 PS_11(0,1),
	compile ps_1_1 PS_11(1,0),
	compile ps_1_1 PS_11(1,1),

};


technique PS_11_DIFF
{
		
    pass P0
    {
    	    
        VertexShader = compile vs_1_1 VS_11();
        PixelShader  = (ps_diff[use_detail*2  + use_ext_lm]);
        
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
        
        MinFilter[0] = anisotropic;
        MagFilter[0] = anisotropic;
        MipFilter[0] = anisotropic;
        maxanisotropy[0] = 8;
        
        
		//render->GetDevice()->SetSamplerState(1,D3DSAMP_MAGFILTER,D3DTEXF_LINEAR);
		//render->GetDevice()->SetTextureStageState(1,D3DTSS_COLOROP,D3DTOP_MODULATE2X);
		//render->GetDevice()->SetTexture(1,m_ext_lm);
		
		Texture[1] = <tex_ext_lm>; // Use the texture parameter defined above
        
        ColorOp[1] = Modulate;
        ColorArg1[1] = Texture;
        ColorArg2[1] = Current;
              
        
        MinFilter[1] = Linear;
        MagFilter[1] = Linear;
        MipFilter[1] = Linear;
        
	
	              
    }  
}




