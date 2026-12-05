#include "ScrollDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Map Units";
	pos 	0,0,200,720;
	border;
}
window
{
	class	"button";
	title	"Map Units";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text";	title "Loaded units"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"list";	obs 0,1; offset 0,4; id DCSGUIID_MAP_UNITS_LIST; winsize 192,320; border; invborder; backcolor 4292861919;}

window { class	"button"; title "New"; obs 0,1; offset 0,2;  winsize 63,20; border; id DCSGUIID_UNIT_NEW; }
window { class	"button"; title "Edit"; obs 1,0; offset 2,0;  border; id DCSGUIID_UNIT_EDIT; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  border; id DCSGUIID_UNIT_DEL; }

window { class	"text";	title "Unit Params"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

//window { class	"text";	title "Name"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"edit";	obs 0,1; offset 0,2; id DCSGUIID_UNIT_NAME; winsize 192,20; border; invborder; backcolor 4292861919;}
window { class	"droplist"; obs 0,1; offset 0,2; id DCSGUIID_UNIT_PLAYSIDE_DROPLIST; winsize 192,20; border; invborder; backcolor 4292861919;}


window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 95,20; border; id DCSGUIID_SET_NODE_UNIT; }
window { class	"button"; title "Clear"; obs 1,0; offset 2,0;  winsize 96,20; border; id DCSGUIID_CLEAR_NODE_UNIT; }

window { class	"text";	title "Subunits"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"list";	obs 0,1; offset 0,4; id DCSGUIID_MAP_SUBUNITS_LIST; winsize 192,160; border; invborder; backcolor 4292861919;}
window { class	"button"; title "Add"; obs 0,1; offset 0,2;  winsize 63,20; border; id DCSGUIID_SUBUNIT_ADD; }
window { class	"button"; title "Edit"; obs 1,0; offset 2,0;  border; id DCSGUIID_SUBUNIT_EDIT; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  border; id DCSGUIID_SUBUNIT_DEL; }

window { class	"button"; obs 0,1; xpos 2; offset 0,8; winsize 192,20; title "Close Extension"; id SCROLL_ID_CLOSEEXTENSION; border; }

