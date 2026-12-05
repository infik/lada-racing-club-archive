// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main

#define BUTTONSIZE_X	128
#define BUTTONSIZE_Y	192
#define BX_OFFSET	30

window 
{
	class	"vdwndstd";
	title 	"Town Units Menu";
	pos 	0,45,1280,979;
	tex_background "resources\interface\units\units_interface_background.t";
}


window { class	"vdwndstd"; pos 920,0,1,1; nostdbackground; id DCSGUIID_ITOWN_MAKE_UNITS_BACK;}
window { class	"vdwndstd"; pos 20,150,330,700; id DCSGUIID_ITOWN_LEADER_STACK_BACK; tex_background "resources\interface\units\stackbackground_3x7.t";} //alpha 127;}
window { class	"vdwndstd"; pos 920,150,330,700; id DCSGUIID_ITOWN_TOWN_STACK_BACK; tex_background "resources\interface\units\stackbackground_3x7.t";}

window { class "button"; pos 200,40,120,40; border; title "Leave Town"; id DCSGUIID_ITOWN_UNITS_LEAVE_TOWN; winstyle "DCS Light Button 2"; }

window { class	"vdwndstd"; pos 10,810,1,1; nostdbackground; id DCSGUIID_ITOWN_HELP_LINE_BACK;}
//window { class	"vdwndstd"; pos 10,900,50,70; id DCSGUIID_ITOWN_HELP_LINE_IMAGE;}
//window { class	"text"; pos 80,900,910,70; id DCSGUIID_ITOWN_HELP_LINE_TEXT;}
window { class "button"; pos 1000,900,80,40; title "Heal"; border; id DCSGUIID_ITOWN_UNITS_HEAL; winstyle "DCS Light Button 2"; }
window { class "button"; obs 1,0; offset 4,0; title "Restore"; border; id DCSGUIID_ITOWN_UNITS_RESTORE; winstyle "DCS Light Button 2"; }
window { class "button"; obs 1,0; offset 4,0; title "Dismiss"; border; id DCSGUIID_ITOWN_UNITS_DISMISS; winstyle "DCS Light Button 2"; }

