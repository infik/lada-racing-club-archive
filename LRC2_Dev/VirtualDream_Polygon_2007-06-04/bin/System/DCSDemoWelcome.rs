// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,1024;
	//nostdbackground;
	//tex_background "resources\\interface\\interface_battle_victory.t";
	tex_background "resources\\interface\\placeholders\\welcome.t";
	center;
}
//window { class "button"; pos 0,226,256,30;  border; title "Return To World Map"; id DCSGUIID_ARENACOMMAND_EXIT; }
window { class "button"; pos 388,692,256,64;  id DCSGUIID_DEMO_WELCOME; tex_background "resources\\interface\\arena\\return.t"; }



