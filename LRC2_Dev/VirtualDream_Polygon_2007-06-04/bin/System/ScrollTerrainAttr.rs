#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Nodes Attributes";
	pos 	0,0,200,246;
	border;
}
window
{
	class	"button";
	title	"Nodes Attributes";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}


window { class	"button"; title "Select Node"; obs 0,1; offset 0,4; xpos 2; winsize 192,20; border; flip; id SCROLL_ID_TERRAIN_NODESELECT_MODE; backcolor_on 4294901760;}
window { class	"text"; title "Node:"; obs 0,1; offset 0,2; xpos 2; winsize 40,20;}
window { class	"text"; title ""; obs 1,0; offset 2,0; winsize 80,20; id SCROLL_ID_TERRAIN_ATTRNODE; }

window { class	"list";	obs 0,1; offset 0,4; xpos 2; id SCROLL_ID_TERRAIN_NODE_ATTRLIST; winsize 192,80; border; invborder; backcolor 4292861919;}

window { class	"edit"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_NODE_ATTRNAME; border; }
window { class	"edit"; obs 0,1; offset 0,2; id SCROLL_ID_NODE_ATTRVAL; border; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 63,20; border; id SCROLL_ID_NODE_SETATTR; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  border; id SCROLL_ID_NODE_DELATTR; }
window { class	"button"; title "Add"; obs 1,0; offset 2,0;  border; id SCROLL_ID_NODE_ADDATTR; }

window { class	"checkbox"; title "Hilight"; obs 0,1; offset 0,2; xpos 2;  winsize 95,20; id SCROLL_ID_NODE_HIGHLIGHT_NODES_WITHATTR; }

