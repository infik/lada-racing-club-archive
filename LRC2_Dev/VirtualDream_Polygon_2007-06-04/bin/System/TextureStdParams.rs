// VD Window Resource Script
#include "GuiToolsDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	title 	"Texture Std Params";
	pos 	0,0,240,148;
	closeicon;
	caption;
	border;
	center;
	makewindow;
}

// Childs

window
{
	class	"vdwndstd";
	pos 170,2,64,64;
	id GUITOOLS_TEXSTD_TEXVIEW;
	border;
	invborder;
}

window { class "text"; title "Tile U"; obs 0,1; offset 0,4; xpos 2; ypos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id GUITOOLS_TEXSTD_TILE_U;}

window { class "text"; title "Tile V"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id GUITOOLS_TEXSTD_TILE_V;}

window { class "text"; title "Offset U"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id GUITOOLS_TEXSTD_OFFSET_U;}

window { class "text"; title "Offset V"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id GUITOOLS_TEXSTD_OFFSET_V;}

window { class "text"; title "Rotate"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id GUITOOLS_TEXSTD_ANGLE;}
