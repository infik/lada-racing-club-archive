#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Resources";
	pos 	0,0,200,368;
	border;
}
window
{
	class	"button";
	title	"Resources";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text";	obs 0,1; offset 2,2; xpos 2; winsize 192,20; border; invborder; backcolor 4292861919; id SCROLL_ID_MESH_FRAGMENTSHADER;}
window { class	"button"; title "Fragment Shader"; obs 0,1; offset 0,2; winsize 192,20; border; id SCROLL_ID_MESH_FRAGMENTSHADERSET;}

window { class	"text";	obs 0,1; offset 2,2; xpos 2; winsize 192,20; border; invborder; backcolor 4292861919;id SCROLL_ID_MESH_FILE;}
window { class	"button"; title "Change Geometry"; obs 0,1; offset 0,2; winsize 192,20; border; id SCROLL_ID_MESH_FILE_CHANGE; }
window { class	"droplist"; obs 0,1; offset 0,2; winsize 192,20; border; invborder; id SCROLL_ID_MESH_FILE_OBJECTCODE; }
window { class	"text"; title "Textures"; obs 0,1; offset 0,2; winsize 192,20;}
window { class	"list"; obs 0,1; offset 0,2; winsize 192,116; border; invborder; backcolor 4292861919; id SCROLL_ID_MESH_FILE_TEXTURES; }

window { class	"button"; title "Set Shadow T"; obs 0,1; offset 0,2; winsize 96,20; border; id SCROLL_ID_MESH_FILE_SET_SHADOW_TEXTURE; }
window { class	"button"; title "Clear";obs 1,0; border; id SCROLL_ID_MESH_FILE_CLEAR_SHADOW_TEXTURE; }
window { class	"text"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; border; invborder; backcolor 4292861919; id SCROLL_ID_MESH_FILE_SHADOW_TEXTURE; }

window { class	"checkbox"; title "Show Shadow Plane"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_MESH_FILE_SHOW_SHADOW_PLANE; }

window { class	"text";	title "Lights Num:"; obs 0,1; offset 0,2; xpos 2; winsize 100,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 90,20; border; id SCROLL_ID_MESH_LIGHTS_NUM; }
