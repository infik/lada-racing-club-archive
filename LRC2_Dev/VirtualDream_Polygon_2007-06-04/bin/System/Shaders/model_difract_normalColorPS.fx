float4 vHelper;

sampler2D smpScreen : register(s1);

float4 ps_main(	in float4 inColor : COLOR,
				in float2 inScreenPos : TEXCOORD1,
				in float4 inNormal : TEXCOORD2) : COLOR
{
	float fOffset = inNormal.z;
	inScreenPos += fOffset;
	//inScreenPos.x += inNormal.x;
	//inScreenPos.y += inNormal.y;
		
	if(inScreenPos.x>1)inScreenPos.x = 1 - frac(inScreenPos.x);
	if(inScreenPos.y>1)inScreenPos.y = 1 - frac(inScreenPos.y);
	
	if(inScreenPos.x<0) inScreenPos.x = - inScreenPos.x;
	if(inScreenPos.y<0) inScreenPos.y = - inScreenPos.y;
	
	//inScreenPos.x *= vHelper.x;
	//sinScreenPos.y *= vHelper.y;
	
	float4 vColor = inColor*inColor.w +
	tex2D(smpScreen, inScreenPos)*(1-inColor.w);
	
	return vColor;
}
