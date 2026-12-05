#include "ScrollNodes.h"

window 
{
	class	"vdwndstd";
	title 	"Nodes Parameters";
	pos 	0,0,200,148;
	border;
}

window
{
	class	"button";
	title	"Nodes Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Select Octree";
	id SCROLLNODES_ID_SELECTOCTREE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Build";
	id SCROLLNODES_ID_BUILD;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Node Size";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLNODES_ID_NODESIZE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "NodesX";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLNODES_ID_NODESX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "NodesZ";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLNODES_ID_NODESZ;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }