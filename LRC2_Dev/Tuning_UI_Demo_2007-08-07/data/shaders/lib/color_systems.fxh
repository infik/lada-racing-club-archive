// various color systems conversion

#define	APPLE_CONVERSIONS

#ifdef	APPLE_CONVERSIONS
const	float3x3 XYZ_to_RGB_conv = float3x3( 2.04148,    -0.969258,    0.0134455,  
  									 -0.564977,    1.87599,    -0.118373,   
									 -0.344713,    0.0415557,   1.01527);
									 
const	float3x3 RGB_to_XYZ_conv = float3x3(0.576700, 0.297361,  0.0270328,  
								   0.185556, 0.627355,  0.0706879, 
								   0.188212, 0.0752847, 0.991248);										 
#else	// bestRGB_CONVERSIONS
const	float3x3 XYZ_to_RGB_conv = float3x3(1.75526, -0.544134, 0.00634681, 
									  -0.483679, 1.50688, -0.0175762,
									  -0.253000, 0.0215528, 1.22570);

const	float3x3 RGB_to_XYZ_conv = float3x3(0.632670, 0.228457,  0.000000,   
									   0.204556, 0.737352,  0.00951424,
									   0.126995, 0.0341908, 0.815696);
#endif									   

									
float3	XYZ_to_RGB(const float3 XYZ)
{			   			    
	return	mul(XYZ, XYZ_to_RGB_conv);
}

float3	RGB_to_XYZ(const float3 rgb)
{	
	return	mul(rgb, RGB_to_XYZ_conv);
}

float3	xyY_to_XYZ( const float3 src )
{
	float f = src.z / src.y;
	return float3( src.x * f, src.z, (1.0 - src.x - src.y) * f );
}

float3	XYZ_to_xyY(const float3 XYZ)
{
	float sum = XYZ.x + XYZ.y + XYZ.z;
	return	float3(XYZ.x/sum, XYZ.y/sum, XYZ.y);
}

float3	RGB_to_xyY( const float3 src )
{
	return	XYZ_to_xyY(RGB_to_XYZ(src));
}

float3	xyY_to_RGB( const float3 src )
{
	return	XYZ_to_RGB(xyY_to_XYZ(src));
}

float3	RGB_to_HSV(const float3 src)
{
	float3	hsv = float3(-1.0.xxx);
	float	color_max = max(src.r, max(src.g, src.b));
	float	color_min = min(src.r, min(src.g, src.b));
	
	hsv.z = color_max;
	
	if (hsv.z != 0.0)
	{
		hsv.y = (color_max - color_min) / color_max;
	}
	
	if (hsv.y != 0.0)
	{
		float	delta = color_max - color_min;
		if (src.r == color_max)
		{
			hsv.x = (src.g - src.b)/delta;
		} else if (src.g == color_max)
		{
			hsv.x = 2.0 + (src.b - src.r)/delta;
		} else
		{
			hsv.x = 4.0 + (src.r - src.g)/delta;
		}
		
		hsv.x *= 60.0;
		if (hsv.x < 0.0)
			hsv.x += 360.0;
		hsv.x /= 360.0;
	}
	
	return	hsv;
}

float3	HSV_to_RGB(float3 hsv)
{
	float3	rgb = float3(0.0.xxx);
	
	if (hsv.y == 0.0)
	{
		if (hsv.z != 0.0)
		{
			rgb = float3(hsv.zzz);
		}
	}else
	{
		hsv.x *= 360.0;
		
		if (hsv.x == 360.0)
		{
			hsv.x = 0.0;
		}
		
		hsv.x /= 60.0;
		float i = floor(hsv.x);
		float f = hsv.x - i;
		float p = hsv.z * (1.0 - hsv.y);
		float q = hsv.z * (1.0 - hsv.y*f);
		float t = hsv.z * (1.0 - hsv.y*(1.0 - f));
		
		float	v = hsv.z;
		if (i == 0.0)
		{
			rgb.r = v;
			rgb.g = t;
			rgb.b = p;
		} else if (i == 1.0)
		{
			rgb.r = q;
			rgb.g = v;
			rgb.b = p;
		}		
		else if (i == 2.0)
		{
			rgb.r = p;
			rgb.g = v;
			rgb.b = t;
		}
		else if (i == 3.0)
		{
			rgb.r = p;
			rgb.g = q;
			rgb.b = v;
		}
		else if (i == 4.0)
		{
			rgb.r = t;
			rgb.g = p;
			rgb.b = v;
		}
		else if (i == 5.0)
		{
			rgb.r = v;
			rgb.g = p;
			rgb.b = q;
		}
	}
	
	return	rgb;
}

float3	RGB_to_Luminicance(const float3 src)
{									 
	return	float3(dot(RGB_to_XYZ_conv[1], src).xxx);
}
