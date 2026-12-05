#include "ScrollDefines_Tree.h"

window 
{
	class	"vdwndstd";
	title 	"Tree Parameters";
	pos 	0,0,200,480;
	border;
}
window
{
	class	"button";
	title	"Tree Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}
window { class	"text"; title "Trunk"; obs 0,1; offset 0,2; winsize 110,20;}
window { class	"text"; title "Bones"; obs 0,1; offset 0,2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_BONES;}
window { class	"text"; title "Height"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_HEIGHT;}
window { class	"text"; title "Curve"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_CURVE;}


window { class	"text"; title "Root Radius"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_ROOT_RADIUS;}
window { class	"text"; title "Top Radius"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_TOP_RADIUS;}
window { class	"text"; title "Segments"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_SEGMENTS;}
window { class	"text"; title "Slices"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_SLICES;}
window { class	"text"; title "Slice R variation"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_SLICE_R_VARIATION;}
window { class	"text"; title "Slice V variation"; obs 0,1; offset 0,2; xpos 2; winsize 110,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border; invborder; id SCROLL_ID_TREE_TRUNK_SLICE_V_VARIATION;}

window { class	"text"; obs 0,2; offset 0,2; xpos 2; winsize 192,20; border; invborder; id SCROLL_ID_TREE_TRUNK_TEXTURE;}
window { class	"button"; title "Trunk texture"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; border; id SCROLL_ID_TREE_TRUNK_SET_TEXTURE;}

window { class	"text"; obs 0,2; offset 0,2; xpos 2; winsize 192,20; border; invborder; id SCROLL_ID_TREE_LEAVES_TEXTURE;}
window { class	"button"; title "Leaves texture"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; border; id SCROLL_ID_TREE_LEAVES_SET_TEXTURE;}

window { class	"checkbox"; title "Render Build Bones"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TREE_RENDER_BUILD_BONES;}

window { class	"button"; title "Rebuild"; obs 0,2; offset 0,2; xpos 2; winsize 192,20; border; id SCROLL_ID_TREE_REBUILD;}


/*
window { class	"text";	title "R"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_PORTAL_SECTOR0; }

window { class	"text";	title "B"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_PORTAL_SECTOR1; border; }


window { class	"text"; title "Size X"; obs 0,1; offset 0,8; xpos 2; winsize 40,20; }
window { class	"edit";	obs 1,0; offset 4,0; winsize 120,20; border; id	SCROLL_ID_PORTAL_XSIZE; }
window { class	"text"; title "Size Y"; obs 0,1; offset 0,4; xpos 2; winsize 40,20; }
window { class	"edit";	obs 1,0; offset 4,0; winsize 120,20; border; id	SCROLL_ID_PORTAL_YSIZE; }
*/

