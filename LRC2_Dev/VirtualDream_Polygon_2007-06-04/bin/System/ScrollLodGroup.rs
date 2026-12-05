#include "ScrollDefines.h"
#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"LOD GRoup Mod";
	pos 	0,0,200,230;
	border;
}
window
{
	class	"button";
	title	"LOD GRoup Mod";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window
{
	class	"checkbox"; title "On";
	obs	0,1; offset 0,2; xpos 2; winsize 192,20;
	id SCROLL_ID_LODGROUP_ON;
}

window { class "list"; obs 0,1; offset 0,2; winsize 192,100; border; invborder; backcolor 4292861919; id SCROLL_ID_LODGROUP_RANGELIST; }

window { class "button"; title "Del"; obs 0,1; offset 0,2; winsize 54,20; border; id SCROLL_ID_LODGROUP_DEL; }
window { class "button"; title "Add"; obs 1,0; offset 2,0; border; id SCROLL_ID_LODGROUP_ADD; }
window { class "edit"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 80,20; id SCROLL_ID_LODGROUP_RANGEVALUE; }

window { class "button"; title "Set"; obs 0,1; offset 0,2; xpos 2; winsize 54,20; border; id SCROLL_ID_LODGROUP_SET; }
window { class "droplist"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 134,20; id SCROLL_ID_LODGROUP_CHILDSLIST; }

window { class "button"; title "Set"; obs 0,1; offset 0,2; xpos 2; winsize 54,20; border; id SCROLL_ID_LODGROUP_SETDIST; }
window { class "edit"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 134,20; id SCROLL_ID_LODGROUP_DIST; }


window { class	"button"; title "Pivot Edit";
	id SCROLL_ID_LODGROUP_PIVOTEDIT;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }