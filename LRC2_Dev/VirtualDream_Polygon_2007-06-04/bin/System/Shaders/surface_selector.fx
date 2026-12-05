
float4x4 mWVPTranspose;
float4 vCenter;
float4 vRadius;

void vs_main(in float4 inPos : POSITION,in float4 inColor : COLOR,
		out float4 outPos : POSITION,
		out float4 outColor : COLOR ,out float2 outUV : TEXCOORD0
		)
{
	float4 vDelta;
	float2 uv;
	vDelta = inPos - vCenter;
	outPos = mul(inPos, mWVPTranspose);
	outColor = inColor;
	float fRel; 
	fRel = sqrt(vDelta.x*vDelta.x + vDelta.z*vDelta.z)/vRadius.x;
	//outUV.x = saturate(vDelta.x*fRel + 0.5f);
	//outUV.y = saturate(vDelta.z*fRel + 0.5f);
	//uv.x = vDelta.x/vRadius.x + 0.5f;
	//uv.y = vDelta.z/vRadius.x + 0.5f;
	float sina;
	float cosa;
	sina = sin(vRadius.y);
	cosa = cos(vRadius.y);

	uv.x = vDelta.x/vRadius.x;
	uv.y = vDelta.z/vRadius.x;

	outUV.x = cosa*uv.x + sina*uv.y;
	outUV.y = sina*uv.x - cosa*uv.y;
	outUV.x += 0.5f;
	outUV.y += 0.5f;


	//outUV = uv;

	//outUV.x = vDelta.x/vRadius.x + 0.5f;
	//outUV.y = vDelta.z/vRadius.x + 0.5f;

	
/*	float fAngle = inH.x + cos(vHelper.x+inH.z)*0.2f;
	float3 inVPos = {sin(fAngle),cos(fAngle),0};
	
	vLightDirDirection0 = mul(vLightDirDirection0, (float3x3)mWorldViewTranspose);
	outUV = inUV;	
	float fLight = dot(inVPos, vLightDirDirection0)*0.5f + 0.5;
	outColor.xyz = min(fLight*inH.w+0.2f,1);
	outColor.w = 1;
	
	outPos = mul(inPosVertex, mWorldViewTranspose);
	inVPos.z = inUV.z;
	outPos.xyz += inVPos * inH.y;
	outPos = mul(outPos, mProjTranspose);*/
}