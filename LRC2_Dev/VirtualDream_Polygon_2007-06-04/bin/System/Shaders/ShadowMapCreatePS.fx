// 
// .dat

float4 ps_main(float2 inDepth : TEXCOORD0) : COLOR
{
	return float4(inDepth.x,0.5f,0,1);
}