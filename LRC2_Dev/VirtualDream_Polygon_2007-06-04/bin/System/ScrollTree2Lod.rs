#include "Scrolltree2.h"

window 
{
	class	"vdwndstd";
	title 	"Lod Parameters";
	pos 	0,0,200,200;
	border;
}
window
{
	class	"button";
	title	"Lod Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class "list"; obs 0,1; offset 0,2; winsize 192,100; border; invborder; backcolor 4292861919; 
	id SCROLLTREE_ID_LOD_LIST;
}

window { class "button"; title "Del"; obs 0,1; offset 0,2; winsize 54,20; border; 
	id SCROLLTREE_ID_LOD_DEL;
}

window { class "button"; title "Add"; obs 1,0; offset 2,0; border;
	id SCROLLTREE_ID_LOD_ADD;
}

window { class "edit"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 80,20; 
	id SCROLLTREE_ID_LOD_ADDDIST;
}

window { class	"text"; title "Dist";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLTREE_ID_LOD_DIST;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Segment Scale";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLTREE_ID_LOD_SEGMENTSCALE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }