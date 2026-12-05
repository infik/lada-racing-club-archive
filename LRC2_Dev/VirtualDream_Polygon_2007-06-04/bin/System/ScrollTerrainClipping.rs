#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Clipping";
	pos 	0,0,200,202;
	border;
}
window
{
	class	"button";
	title	"Clipping";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"checkbox"; title "Use T Nodes Clipping"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_TNODES_CLIPPING;}
window { class	"text"; title "left"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class	"edit"; obs 1,0; winsize 92,20; border; id SCROLL_ID_TERRAIN_CLIPPING_LEFT_BORDER;}

window { class	"text"; title "right"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class	"edit"; obs 1,0; winsize 92,20; border; id SCROLL_ID_TERRAIN_CLIPPING_RIGHT_BORDER;}


window { class	"text"; title "top"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class	"edit"; obs 1,0; winsize 92,20; border; id SCROLL_ID_TERRAIN_CLIPPING_TOP_BORDER;}

window { class	"text"; title "bottom"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class	"edit"; obs 1,0; winsize 92,20; border; id SCROLL_ID_TERRAIN_CLIPPING_BOTTOM_BORDER;}

window { class	"checkbox"; title "Use Cliffs Clipping"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFFS_CLIPPING;}
