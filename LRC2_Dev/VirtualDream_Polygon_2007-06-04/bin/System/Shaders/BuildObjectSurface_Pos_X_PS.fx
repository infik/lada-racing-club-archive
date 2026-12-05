struct PS_INPUT
{
	float2 Depth : TEXCOORD0;
	//float4 inColor : COLOR0;
};

/*struct PS_INPUT
{
	float2 Depth : TEXCOORD0;
};*/

struct PS_OUTPUT
{
     vector diffuse : COLOR0;
};

PS_OUTPUT ps_main(PS_INPUT input)
{
	PS_OUTPUT output;
	//output.diffuse.xyzw = 1.0f;
	//output.diffuse = input.Depth.x;///input.Depth.y;
//	output.diffuse.x = 1.0f;//input.inColor;
//	output.diffuse.y = 1.0f;
//	output.diffuse.z = 1.0f;
//	output.diffuse.a = 1.0f;
//	output.diffuse = input.inColor.x;


	output.diffuse = input.Depth.x;///input.Depth.y;
	return output;

//	return output;
}


