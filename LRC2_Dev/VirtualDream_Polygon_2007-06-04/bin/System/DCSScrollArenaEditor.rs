#include "ScrollDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Map Editor";
	pos 	0,0,200,910;
	border;
}
window
{
	class	"button";
	title	"Map Editor";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text";	title "Map file"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"text";	obs 0,1; offset 0,2; id DCSGUIID_ARENAEDITOR_ARENA_FILE; winsize 192,20; border; invborder; backcolor 4292861919;}

window { class	"button"; obs 0,1; offset 0,2; title "Save"; id DCSGUIID_ARENAEDITOR_SAVE; winsize 63,20; border; }
window { class	"button"; obs 1,0; offset 2,0; title "Save As"; id DCSGUIID_ARENAEDITOR_SAVEAS; border; }
window { class	"button"; obs 1,0; offset 2,0; title "Load"; id DCSGUIID_ARENAEDITOR_LOAD; border; }

window { class	"text";	title "Background scene"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"text";	obs 0,1; offset 0,2; id DCSGUIID_ARENAEDITOR_BACKGROUND_SCENE; winsize 192,20; border; invborder; backcolor 4292861919;}

window { class	"button"; obs 0,1; offset 0,2; title "Set"; id DCSGUIID_ARENAEDITOR_SET_BACKGROUND; winsize 95,20; border; }
window { class	"button"; obs 1,0; offset 2,0; title "Clear"; id DCSGUIID_ARENAEDITOR_CLR_BACKGROUND; border; }


window { class	"text"; title "Dimension"; obs 0,1; offset 0,2; winsize 80,20; xpos 2; id 0; }

window { class	"text";	title "X"; obs 0,1; offset 2,2; xpos 2; winsize 12,20;}

window { class	"edit";	offset 12,0; winsize 80,20; border; id	DCSGUIID_ARENAEDITOR_NODESX; }

window { class	"text";	title "Z"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id DCSGUIID_ARENAEDITOR_NODESZ; border; }

window { class	"text"; title "Grid Step"; obs 0,1; offset 0,4; xpos 2; winsize 80,20; id 0; }
window { class	"edit"; obs 1,0; offset 30,0; winsize 80,20; border; id DCSGUIID_ARENAEDITOR_GRIDSTEP; }


window { class	"button"; title "Edit Mode"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; xpos 2; border; flip; id DCSGUIID_ARENAEDITOR_EDITMODE; backcolor_on 4294901760;}
window { class	"text"; obs 0,1; xpos 2; offset 0,2; winsize 120,20; title "Selection Width"; }
window { class	"edit"; obs 1,0; offset 10,0; winsize 63,20; border; id DCSGUIID_ARENAEDITOR_SELECTION_WIDTH; }

window { class	"button"; obs 0,1; offset 0,2; xpos 2; title "Block Node"; id DCSGUIID_ARENAEDITOR_SETBLOCK_MODE; winsize 95,20; border; flip;}
window { class	"button"; obs 1,0; offset 2,0; title "Clear Block"; id DCSGUIID_ARENAEDITOR_CLRBLOCK_MODE; border; flip;}

//window { class	"text"; title "PPR Brush Width"; obs 0,1; offset 0,2; xpos 2; winsize 120,20; }
//window { class	"edit"; obs 1,0; offset 10,0; winsize 63,20; border;id SCROLL_ID_TERRAIN_PPR_BRUSH_WIDTH;}


window { class	"checkbox"; title "Render Nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_RENDER_NODES;}
//window { class	"checkbox"; title "Render Walkmap"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_RENDER_WALKMAP;}
window { class	"checkbox"; title "Hide blocked"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_HIDEBLOCKED;}


window { class	"text"; title "Node:"; obs 0,1; offset 0,2; xpos 2; winsize 40,20;}
window { class	"text"; title ""; obs 1,0; offset 2,0; winsize 80,20; id DCSGUIID_ARENAEDITOR_CURRENT_NODE; }

window { class	"text";	title "Node scene"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"text";	obs 0,1; offset 0,2; id DCSGUIID_ARENAEDITOR_NODESCENE; winsize 192,20; border; invborder; backcolor 4292861919;}

window { class	"button"; obs 0,1; offset 0,2; title "Set"; id DCSGUIID_ARENAEDITOR_SET_NODESCENE; winsize 95,20; border; }
window { class	"button"; obs 1,0; offset 2,0; title "Clear"; id DCSGUIID_ARENAEDITOR_CLR_NODESCENE; border; }

window { class	"text";	title "Node attributes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"list";	obs 0,1; offset 0,4; id SCROLL_ID_ATTRLIST; winsize 192,80; border; invborder; backcolor 4292861919;}

window { class	"edit"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_ATTRNAME; border; }
window { class	"edit"; obs 0,1; offset 0,2; id SCROLL_ID_ATTRVAL; border; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 95,20; border; id SCROLL_ID_SETATTR; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  winsize 96,20; border; id SCROLL_ID_DELATTR; }

window { class	"droplist"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_ATTR_DROPLIST; border; }

window { class	"checkbox"; title "Blocked node"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_BLOCKNODE;}
window { class	"checkbox"; title "Orientation"; obs 0,1; offset 0,2; xpos 2; winsize 102,20; id DCSGUIID_ARENAEDITOR_RENDER_ORIENTATION;}
window { class	"button"; title "Flip"; obs 1,0; offset 2,0; border; winsize 88,20; id DCSGUIID_ARENAEDITOR_FLIPORIENTATION;}


window { class	"button"; obs 0,2; xpos 2; offset 0,2; winsize 192,20; title "Fill By Scene"; id DCSGUIID_ARENAEDITOR_FILL_NODESCENE; border; }
window { class	"checkbox"; title "Random fill"; obs 0,1; offset 0,2; xpos 2; winsize 92,20; id DCSGUIID_ARENAEDITOR_SCENERANDOMFILL;}
window { class	"edit"; obs 1,0; offset 18,0; winsize 80,20; border; id DCSGUIID_ARENAEDITOR_SCENERANDOMFILLVAL; }

window { class	"button"; obs 0,2; xpos 2; offset 0,2; winsize 105,20; title "Apply Height"; id DCSGUIID_ARENAEDITOR_APPLYHEIGHT; border; }
window { class	"edit"; obs 1,0; offset 5,0; winsize 80,20; border; id DCSGUIID_ARENAEDITOR_APPLYHEIGHT_YOFFSET; }


window { class	"text"; title "Ajust Height" ; obs 0,1; xpos 2;  winsize 105,20;}
window { class	"button"; obs 0,1; xpos 2; offset 0,2; winsize 52,20; title "Up"; id DCSGUIID_ARENAEDITOR_AJUSTHEIGHT_UP; border; }
window { class	"button"; obs 1,0; offset 2,0; border; title "Down"; id DCSGUIID_ARENAEDITOR_AJUSTHEIGHT_DOWN; }
window { class	"edit"; obs 1,0; offset 5,0; winsize 80,20; border; id DCSGUIID_ARENAEDITOR_AJUSTHEIGHT_POWER; }
window { class	"checkbox"; title "Unfreezed only"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id DCSGUIID_ARENAEDITOR_UNFREEZEDONLY;}

window { class	"button"; obs 0,1; xpos 2; offset 0,2; winsize 192,20; title "Load Info from Terrain"; id DCSGUIID_ARENAEDITOR_LOAD_INFO_FROM_TERRAIN; border; }

window { class	"button"; obs 0,2; xpos 2; offset 0,2; winsize 192,20; title "Close Extension"; id SCROLL_ID_CLOSEEXTENSION; border; }


/*
window { class	"list";	obs 0,1; offset 0,4; id SCROLL_ID_ATTRLIST; winsize 192,80; border; invborder; backcolor 4292861919;}

window { class	"edit"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_ATTRNAME; border; }
window { class	"edit"; obs 0,1; offset 0,2; id SCROLL_ID_ATTRVAL; border; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 95,20; border; id SCROLL_ID_SETATTR; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  winsize 96,20; border; id SCROLL_ID_DELATTR; }
*/

