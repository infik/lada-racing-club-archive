#include "DcsDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1280,1024;
	nostdbackground;
}

// left ornament
window { class "vdwndstd"; pos 0,0,264,1024; tex_background "resources\\interface\\main menu\\main_menu_left.t"; }
window { class "vdwndstd"; pos 778,0,512,1024; tex_background "resources\\interface\\main menu\\main_menu_right.t"; }

// buttons
window { class "button"; pos 928,50,256,64; title "New Game"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_NEW_GAME; }
window { class "button"; obs 0,1; offset 0,20; title "Load"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_LOAD; }
window { class "button"; obs 0,1; offset 0,20; title "Options"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_OPTIONS; }
window { class "button"; obs 0,1; offset 0,20; title "Credits"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_CREDITS; }
window { class "button"; obs 0,1; offset 0,20; title "Exit"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_EXIT; }
                   