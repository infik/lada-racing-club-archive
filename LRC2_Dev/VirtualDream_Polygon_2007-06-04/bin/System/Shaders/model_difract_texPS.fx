// shader for difraction from texture
// .Dat Company, Ilya Frolov, 
// 06_04_04 - created

float4 vHelper;
sampler2D smpDiffuse : register(s0);
sampler2D smpScreen : register(s1);
sampler2D smpDifr : register(s2);

float4 ps_main(	in float2 inScreenPos : TEXCOORD1,
				in float4 inNormal : TEXCOORD2,
				in float2 inUv0 : TEXCOORD0 ) : COLOR
{
	float4 vDiffuse = tex2D(smpDiffuse,inUv0);
	float fDist = tex2D(smpDifr,inUv0);
	float fOffset =  fDist * vHelper.z;
	inScreenPos += fOffset;
	//inScreenPos.x += inNormal.x;
	//inScreenPos.y += inNormal.y;
		
	if(inScreenPos.x>1)inScreenPos.x = 1 - frac(inScreenPos.x);
	if(inScreenPos.y>1)inScreenPos.y = 1 - frac(inScreenPos.y);
	if(inScreenPos.x<0) inScreenPos.x = - inScreenPos.x;
	if(inScreenPos.y<0) inScreenPos.y = - inScreenPos.y;
	
	
	float4 vColor = (1-vDiffuse.w)*tex2D(smpScreen, inScreenPos) + vDiffuse * (vDiffuse.w);
	//float4 vColor = 0.5*tex2D(smpScreen, inScreenPos) + 0.5 * vDiffuse;
	vColor.w = saturate(fDist*1000);
	return vColor;

	
}
