#include "ScrollDefines.h"
#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Geometry";
	pos 	0,0,200,370;
	border;
}
window
{
	class	"button";
	title	"Geometry";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}


window { class	"button"; title "Load"; obs 0,1; offset 0,4; xpos 2; winsize 95,20; border; id SCROLL_ID_TERRAIN_LOADGEOMETRY;}
window { class	"button"; title "Delete"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_DELETEGEOMETRY;}

window { class	"button"; title "Move"; obs 0,1; offset 0,4; xpos 2; winsize 192,20; border; flip; id SCROLL_ID_TERRAIN_MOVEGEOMETRY;}

window { class	"button"; title "Resnap"; obs 0,1; offset 0,4; border; id SCROLL_ID_TERRAIN_RESNAPGEOMETRY;}

window { class	"list"; title ""; obs 0,1; offset 0,4; border; invborder; ralign; backcolor 4292861919; winsize 192,200; id SCROLL_ID_TERRAIN_GEOMETRYLIST;}

window { id SCROLL_ID_TERRAIN_GEOMETRYBRUSH; class "droplist"; obs 0,1; offset 0,2; border; winsize 192,20;}

window { class	"text"; title "Offset by node"; obs 0,1; offset 0,2; xpos 2; winsize 192,20;}

window { class	"button"; title "XL"; obs 0,1; offset 0,2; xpos 2; winsize 47,20; border; id SCROLL_ID_TERRAIN_OFFSETBYNODE_XL;}
window { class	"button"; title "XR"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_OFFSETBYNODE_XR;}
window { class	"button"; title "ZL"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_OFFSETBYNODE_ZL;}
window { class	"button"; title "ZR"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_OFFSETBYNODE_ZR;}



	