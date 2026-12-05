#include "ToolsDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,310,365;
	center; border; caption; closeicon;
	title "Color selector";
	winstyle "Dao Color Selector";

}

window { class "colormap"; pos 0,2,256,256; border; invborder; backcolor 4292861919; id ID_COLORSELECTOR_RG_COLORMAP; }
window { class "colorscroll"; obs 1,0; offset 2,0; winsize 20,255; border; invborder; backcolor 4292861919; id ID_COLORSELECTOR_B_COLORMAP; }

window { class "edit"; obs 0,1; offset 0,2; xpos 0; winsize 92,20; border; invborder; id ID_COLORSELECTOR_R_EDIT;}
window { class "edit"; obs 1,0; offset 2,0; border; invborder; id ID_COLORSELECTOR_G_EDIT;}
window { class "edit"; obs 1,0; offset 2,0; border; invborder; id ID_COLORSELECTOR_B_EDIT;}

window { class "vdwndstd"; obs 0,1; offset 0,2; xpos 0; winsize 278,30; border; invborder; id ID_COLORSELECTOR_CURRENT_COLOR; }

                   