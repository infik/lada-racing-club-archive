// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main

#define BUTTONSIZE	60

window 
{
	class	"vdwndstd";
	title 	"Town Units";
	pos 	0,0,1280,1024;
	tex_background "resources\interface\int_town_back.t";
}

window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,0; border; flip; title "TOWN"; id DCSGUIID_ITOWN_TOWN; }
window { class "button"; offset 65,0; border; title "UNITS"; flip; id DCSGUIID_ITOWN_UNITS; }
window { class "button"; offset 65,0; border; title "BUILD"; flip; id DCSGUIID_ITOWN_BUILD; }
window { class "button"; offset 65,0; border; title "MAGIC"; flip; id DCSGUIID_ITOWN_MAGIC; }
window { class "button"; offset 65,0; border; title "EXIT"; id DCSGUIID_ITOWN_EXIT; }