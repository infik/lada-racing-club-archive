#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	caption;
	pos 	0,0,320,140;
	title "New Map...";
	border;
	center;
}

window { class "text"; pos 2,2,120,20; title "Map Size X,Z"}
window { class "edit"; border; invborder; pos 2,24,70,20; id DCSGUIID_NEWMAP_XSIZE;}
window { class "edit"; border; invborder; obs 1,0; offset 10,0; id DCSGUIID_NEWMAP_ZSIZE;}


window { class "edit"; text "512"; border; invborder; pos 2,44,70,20; id DCSGUIID_NEWMAP_HIWIDTH;}
window { class "edit"; text "512"; border; invborder; obs 1,0; offset 10,0; id DCSGUIID_NEWMAP_HIHEIGHT;}

window { class "button"; border; pos 160,70,70,20; title "Cancel"; id DCSGUIID_NEWMAP_CANCEL;}
window { class "button"; border; obs 1,0; offset 10,0; title "Create"; id DCSGUIID_NEWMAP_CREATE;}
window { class "checkbox"; obs 0,1; offset 0,2; xpos 2; winsize 300,20; title "Confirmation : All unsaved data will be lost"; id DCSGUIID_NEWMAP_CREATE_CONFIRM;}
