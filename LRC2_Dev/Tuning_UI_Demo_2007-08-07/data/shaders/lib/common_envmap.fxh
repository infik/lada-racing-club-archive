struct vertexOutput_FFP_PS1_Envmap {
	float4 hpos : POSITION;
	float4 diffColor : COLOR0;
	float2 texCoord : TEXCOORD0;
	float3 reflectVec : TEXCOORD1;
};


struct vertexOutput_PS2_Envmap {
	float4 hpos : POSITION;
	float2 texCoord : TEXCOORD0;
	float3 normVec : TEXCOORD1;
	float3 eyeVec : TEXCOORD2;
	float3 lightVec : TEXCOORD3;
};

vertexOutput_PS2_Envmap VS_PS2_Envmap(vertexInputDefault IN)
{
	float4 Position = float4(IN.Position.xyz, 1.0);
	
	float3 Nn, V, Ln;
	VS_GetWorldNVunL(Position, IN.Normal, Nn, V, Ln);

    vertexOutput_PS2_Envmap OUT;
	OUT.hpos = mul(Position, WORLDVIEWPROJECTION);
	OUT.texCoord = IN.UV0;
	OUT.normVec = Nn;
	OUT.eyeVec = V;
	OUT.lightVec = Ln;
	return OUT;
}
