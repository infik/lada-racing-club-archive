float4x4 mWVPTranspose;
float4 vHelper;

void vs_main(	in float4 inPos : POSITION0,
				in float4 inColor : COLOR0,
				in float4 inUv0 : TEXCOORD0,		// x,y = uv, z = age, w - num line
				in float3 inMoveDir : TEXCOORD1,
				out float4 vPos : POSITION0,
				out float2 vUv0 : TEXCOORD0,
				out float4 vColor : COLOR )
{
	//inPos.y += cos((vHelper.y + inUv0.z + inUv0.w)*5)* inUv0.z*3.0f;
	//inPos.x += cos((vHelper.y + inUv0.z + inUv0.w)*5)* inUv0.z*3.0f;
	//inPos.z += sin((vHelper.y - inUv0.z + inUv0.w)*5)* inUv0.z*3.0f;
	
	//inPos.y += cos((vHelper.y + inUv0.z + inUv0.w)*60)*0.05f;
	//inPos.y += sin((vHelper.y*2 - inUv0.z + inUv0.w)*40)*0.08f;
	
	//inMoveDir = inMoveDir * vHelper.x * inUv0.z * 10;
	//inPos.xyz += inMoveDir;
	
	vPos = mul(inPos, mWVPTranspose);
	
	vUv0.y = inUv0.y;
	//vUv0.x = ((inUv0.z-vHelper.x)/(vHelper.y-vHelper.x))*vHelper.z;
	vUv0.x = inUv0.x;
	
	vColor = inColor;
	//if(vHelper.x >= inUv0.z) vColor = 0;
	//if(vHelper.y <= inUv0.z) vColor = 0;
}