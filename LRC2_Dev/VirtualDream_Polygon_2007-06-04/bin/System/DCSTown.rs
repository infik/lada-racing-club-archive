// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main

#define BUTTONSIZE	100
#define BUTTONSIZE_Y	26
#define BUTTONOFFSET_X	105

window 
{
	class	"vdwndstd";
	title 	"Town Units";
	pos 	0,0,1280,45;
	border;
	winstyle "DCS Tiny Window";
}

window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE_Y; offset 0,0; border; flip; title "TOWN"; id DCSGUIID_ITOWN_TOWN;winstyle "DCS Light Button"; }
window { class "button"; offset BUTTONOFFSET_X,0; border; title "UNITS"; flip; id DCSGUIID_ITOWN_UNITS;winstyle "DCS Light Button"; }
window { class "button"; offset BUTTONOFFSET_X,0; border; title "LEADERS"; flip; id DCSGUIID_ITOWN_LEADERS;winstyle "DCS Light Button"; }
window { class "button"; offset BUTTONOFFSET_X,0; border; title "BUILD"; flip; id DCSGUIID_ITOWN_BUILD;winstyle "DCS Light Button"; }
window { class "button"; offset BUTTONOFFSET_X,0; border; title "Magic"; flip; id DCSGUIID_ITOWN_MAGIC;winstyle "DCS Light Button"; }
window { class "button"; offset BUTTONOFFSET_X,0; border; title "EXIT"; id DCSGUIID_ITOWN_EXIT;winstyle "DCS Light Button"; }