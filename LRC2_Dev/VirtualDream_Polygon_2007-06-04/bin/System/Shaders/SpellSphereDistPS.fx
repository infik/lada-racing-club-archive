sampler2D smpDiffuse : register(s0);
sampler2D smpScreen : register(s1);


float4 ps_main(	in float2 inUv			: TEXCOORD0,	
				in float2 inScreenPos	: TEXCOORD1,
				in float4 inNormal		: TEXCOORD2,
				in float4 inColor		: COLOR ) : COLOR
{
	float fOffset = inNormal.z*0.04f;
	inScreenPos += fOffset;
		
	if(inScreenPos.x>1)inScreenPos.x = 1 - frac(inScreenPos.x);
	if(inScreenPos.y>1)inScreenPos.y = 1 - frac(inScreenPos.y);
	if(inScreenPos.x<0) inScreenPos.x = - inScreenPos.x;
	if(inScreenPos.y<0) inScreenPos.y = - inScreenPos.y;
		
	//float4 vColor = tex2D(smpScreen, inScreenPos) * (1-inColor.w)
	// + tex2D(smpDiffuse, inUv) * inColor.w;
	
	float4 vColor = tex2D(smpScreen, inScreenPos)
	 + (tex2D(smpDiffuse, inUv)*inColor.w);
	
	vColor.w = 1;
	//vColor.w = inColor.w;
	return vColor;
}
