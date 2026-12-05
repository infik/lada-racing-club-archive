// final fragment for per pixel lighting
// .dat

float4x4 mViewProjTranspose;
float4 vCamPos;

void fPPLight(	in float3 vInPos : r_Pos,
				in float3 vInNormal : r_Normal,
				in float3 vInTangent : r_Tangent,
				in float3 vInBinormal : r_Binormal,
				out float4 vOutPos : POSITION,				
				out float4 vOutColor : COLOR,
				out float3 vEyeDir : TEXCOORD4,
				out float3 Tan_WTMX : TEXCOORD5,
				out float3 Tan_WTMY : TEXCOORD6,
				out float3 Tan_WTMZ : TEXCOORD7)
{
	vOutPos = mul(float4(vInPos,1),mViewProjTranspose);
	vEyeDir = normalize(vInPos - vCamPos);
	
	Tan_WTMX = float3(vInTangent.x,vInBinormal.x,vInNormal.x);
	Tan_WTMY = float3(vInTangent.y,vInBinormal.y,vInNormal.y);
	Tan_WTMZ = float3(vInTangent.z,vInBinormal.z,vInNormal.z);
	
	vOutColor = 1;
};

vertexfragment fsh_pplight = compile_fragment vs_2_0 fPPLight();