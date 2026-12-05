float4x4	LastWorld : WORLD;
float4x4	LastView : VIEW;
float4x4	LastViewProj : VIEWPROJECTION;

float4x4	LastWorldViewProjection()
{
	return	mul(LastViewProj, LastWorld);
}

struct	VS_OUTPUT_VELOCITY
{
	float4	Position : POSITION0;
    float4  PosProjSpaceCurrent : TEXCOORD0;
    float4  PosProjSpaceLast : TEXCOORD1;
    float4  Depth : TEXCOORD2;
};


const float depthMin = 0.3;
const float depthMax = 10000;


const float focusDepth = 50;
const float focusRange = 250;

void ps_velocity(in VS_OUTPUT_VELOCITY input, out float4 pColor : COLOR)
{
	float4 vPosProjSpaceCurrent = input.PosProjSpaceCurrent;
	float4 vPosProjSpaceLast = input.PosProjSpaceLast;
	
    vPosProjSpaceCurrent.xy /= vPosProjSpaceCurrent.w;
    vPosProjSpaceLast.xy /= vPosProjSpaceLast.w;
    
    float2 velocity = vPosProjSpaceCurrent.xy - vPosProjSpaceLast.xy;
    velocity /= 2.0f;   


	
	float depth = clamp(input.Depth.x, depthMin, depthMax);

	float depthBlur = saturate(abs(depth - focusDepth) / focusRange);

	pColor = float4(velocity, (depth - depthMin)/(depthMax - depthMin), depthBlur);

}
