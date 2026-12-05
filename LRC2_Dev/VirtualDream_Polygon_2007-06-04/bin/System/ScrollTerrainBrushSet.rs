#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Brush Set";
	pos 	0,0,200,670;
	border;
}
window
{
	class	"button";
	title	"Brush Set";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Not loaded"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_TERRAIN_BRUSH_SET_NAME; }
window { class	"button"; title "Load"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; id SCROLL_ID_TERRAIN_BRUSH_SET_LOAD;sc_imagea c_back  "resources\white.t" }
window { class	"button"; title "Save"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_BRUSH_SET_SAVE; }
window { class	"button"; title "Save As"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_BRUSH_SET_SAVEAS; }
window { class "list"; obs 0,1; offset 0,2; xpos 2; winsize 192,280; border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_BRUSH_SET_LIST; 
/*sc_image c_vscroll_button0  "resources\yellow.t"; 
sc_imagea c_vscroll_button0  "resources\white.t";
sc_imagemo c_vscroll_button0  "resources\2.t";
sc_image c_vscrollslider  "resources\yellow.t"; 
sc_imagea c_vscrollslider  "resources\white.t";
sc_imagemo c_vscrollslider  "resources\2.t";
vscroll_buttons;
//vscroll_bw 8;
font "resources\fonts\Verdana_30_bold.fd";
vscroll_buttons;*/
sc_color c_seltext 4278190335; 
sc_color c_selback 0;//4278190080;

hscroll;
hscroll_buttons;
//text_color 4278190335;
}

window { class "vdwndstd"; obs 0,1; offset 0,2; xpos 2; winsize 192,192; border; invborder; id SCROLL_ID_TERRAIN_BRUSH_SET_SELECTED_TEXTURE; }
window { class	"button"; title "Add Brush"; obs 0,1; offset 0,2; xpos 2; winsize 96,20; border; id SCROLL_ID_TERRAIN_BRUSH_SET_ADD;}
window { class	"button"; title "Del Brush"; obs 1,0; offset 1,0; border; id SCROLL_ID_TERRAIN_BRUSH_SET_DEL;}
window { class	"checkbox"; title "Component brush"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_BRUSH_SET_COMPONENT;}
window { class	"button"; title "Edit Mode"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; flip; id SCROLL_ID_TERRAIN_BRUSH_SET_EDITMODE; backcolor_on 4294901760;}
window { class	"checkbox"; title "Paint Cliffs"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_BRUSH_SET_ALLOW_PAINT_CLIFFS;}
window { class	"checkbox"; title "Eraser mode"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_BRUSH_ERASER_MODE;}
