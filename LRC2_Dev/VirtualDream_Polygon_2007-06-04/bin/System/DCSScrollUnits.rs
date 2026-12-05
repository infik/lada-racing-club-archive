#include "ScrollDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Units profiles";
	pos 	0,0,200,510;
	border;
}
window
{
	class	"button";
	title	"Units profiles";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text";	title "Units profiles"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"list";	obs 0,1; offset 0,4; id DCSGUIID_UNITS_PROFILES_LIST; winsize 192,320; border; invborder; backcolor 4292861919;}

window { class	"button"; title "New"; obs 0,1; offset 0,2;  winsize 63,20; border; id DCSGUIID_UNIT_PROFILE_NEW; }
window { class	"button"; title "Edit"; obs 1,0; offset 2,0;  border; id DCSGUIID_UNIT_PROFILE_EDIT; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  border; id DCSGUIID_UNIT_PROFILE__DEL; }

window { class	"text";	title "Node Leader"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"text";	obs 0,1; offset 0,4; id DCSGUIID_NODE_UNIT; winsize 192,20; border; invborder; backcolor 4292861919;}

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 95,20; border; id DCSGUIID_SET_NODE_UNIT; }
window { class	"button"; title "Clear"; obs 1,0; offset 2,0;  winsize 96,20; border; id DCSGUIID_CLEAR_NODE_UNIT; }

window { class	"button"; obs 0,2; xpos 2; offset 0,2; winsize 192,20; title "Close Extension"; id SCROLL_ID_CLOSEEXTENSION; border; }

