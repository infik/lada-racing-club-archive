
void fTest( in float4 vPos : r_Pos,
			out float4 OutPos : POSITION0,
			out float4 OutColor : COLOR0 )
{
	OutPos = vPos;
	OutColor = float4(1,0,0,1);
}

vertexfragment fsh_test = compile_fragment vs_2_0 fTest();