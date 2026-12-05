#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Camera Parameters";
	pos 	0,0,200, 358;
	border;
}

window
{
	class	"button";
	title	"Camera Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window
{
	class	"checkbox"; title "Using";
	obs	0,1; offset 0,2; xpos 2; winsize 192,20;
	id SCROLL_ID_CAMERA_USING;
}


window { class	"text"; title "Fov";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_FOV;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window { class	"text"; title "Z Near";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_ZNEAR;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"text"; title "Z Far";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_ZFAR;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window { class	"text"; title "Fog Start";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_FOGSTART;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"text"; title "Fog End";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_FOGEND;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"text"; title "Fog Density";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_CAMERA_FOGDENSITY;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"button"; title "Type Fog";
	id SCROLL_ID_CAMERA_FOGTYPE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194, 20; border;
}

window { class	"button"; title "Color Fog";
	id SCROLL_ID_CAMERA_FOGCOLOR;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194, 20; border;
}