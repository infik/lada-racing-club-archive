#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Terrain Parameters";
	pos 	0,0,200, 340;
	border;
}

window
{
	class	"button";
	title	"Terrain Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window{ class "edit"; title "4";
	id SCROLL_ID_TERR2_SIZEX;
	offsetbysize 0,1; xpos 4; winsize 94,20;  border; }

window{ class "edit"; title "4";
	id SCROLL_ID_TERR2_SIZEY;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class	"button"; title "Create Terrain";
	id SCROLL_ID_TERR2_CREATE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class "list";
	id SCROLL_ID_TERR2_LISTBRUSH;
	obs 0,1; offset 0,2; xpos 2; winsize 192, 120; border; invborder; backcolor 4292861919;
}
window { class	"button"; title "Edit Node";
	id SCROLL_ID_TERR2_EDITMODE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Rebuild Patch";
	id SCROLL_ID_TERR2_REBUILDPATCH;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Render Patch";
	id SCROLL_ID_TERR2_RENDERDPATCH;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Render Grid";
	id SCROLL_ID_TERR2_RENDERDGRID;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Build Octree";
	id SCROLL_ID_TERR2_BUILDOCTREE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Road Edit";
	id SCROLL_ID_TERR2_ROADEDIT;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }
