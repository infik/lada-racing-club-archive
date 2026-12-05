// Pixel shader for rendering terrain

/*
// 1/512
static const float fStepx = 0.001953125;
static const float fStepy = 0.001953125;
*/

// 1/1024

static const float fStepx = 0.0009765625;
static const float fStepy = 0.0009765625;

sampler2D samDiffuse : register( s0 );
sampler2D samDiffuse2 : register( s0 );
sampler2D samShadow : register( s2 );
sampler2D samShadowBorder : register( s3 );

struct PS_INPUT
{
	float4 color : COLOR;
	float4 lightpos : TEXCOORD0;
};



float4 ps_main(PS_INPUT input) : COLOR
{
	return input.color;
	/*
	float4 vColor;
	
	float2 ShadowTexC = 0.5 * input.lightpos.xy / input.lightpos.w + float2( 0.5, 0.5 );
    ShadowTexC.y = 1.0f - ShadowTexC.y;
    
    float2 BorderTexC = saturate(ShadowTexC);
    float fBorder = tex2D( samShadowBorder,  BorderTexC);
    
    
    // filtering 2x2 version
    float fFilter[4];
    fFilter[0] = ( tex2D( samShadow, ShadowTexC ) > input.lightpos.z) ? 0.0f : 0.50f;  
    fFilter[1] = ( tex2D( samShadow, float2(ShadowTexC.x + fStepx,ShadowTexC.y) ) > input.lightpos.z) ? 0.0f : 0.50f;  
    fFilter[2] = ( tex2D( samShadow, float2(ShadowTexC.x + fStepx,ShadowTexC.y + fStepy) ) > input.lightpos.z) ? 0.0f : 0.50f;  
    fFilter[3] = ( tex2D( samShadow, float2(ShadowTexC.x,ShadowTexC.y + fStepy) ) > input.lightpos.z) ? 0.0f : 0.50f;  
    
    float fShadow = (fFilter[0] + fFilter[1] + fFilter[2] + fFilter[3])/4;
    vColor = float4(0,0,0,fShadow*fBorder.x);
    */
    
    // no filtering version
    /*
    float fShadow= ( tex2D( samShadow, ShadowTexC ) > input.lightpos.z) ? 0.0f : 0.50f;  
    vColor = float4(0,0,0,fShadow*fBorder.x);
    */
    
    
    // debug border
    /*
    if(ShadowTexC.y > 1.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.y < 0.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.x > 1.0f) vColor = float4(1,0,0,1);
    if(ShadowTexC.x < 0.0f) vColor = float4(1,0,0,1);
    
	
	return vColor;
	*/
}

