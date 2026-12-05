#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Lod";
	pos 	0,0,200,230;
	border;
}
window
{
	class	"button";
	title	"Lod";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "list"; obs 0,1; offset 0,2; winsize 192,100; border; invborder; backcolor 4292861919; 
id SCROLL_ID_MESH_LOD_LIST; }

window { class "button"; title "Del"; obs 0,1; offset 0,2; winsize 54,20; border; 
id SCROLL_ID_MESH_LOD_DEL; }

window { class "button"; title "Add"; obs 1,0; offset 2,0; border; 
id SCROLL_ID_MESH_LOD_ADD; }

window { class "edit"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 80,20; 
id SCROLL_ID_MESH_LOD_ADDDIST; }


window { class "button"; title "Set"; obs 0,1; offset 0,2; xpos 2; winsize 54,20; border; 
id SCROLL_ID_MESH_LOD_SET_GEO; }

window { class "text"; title "filename"; obs 1,0; offset 2,0; winsize 134,20; 
id SCROLL_ID_MESH_LOD_GEO_NAME; }
window { class "droplist"; obs 0,1; offset 0,2; xpos 2; border; invborder; backcolor 4292861919; winsize 192,20; 
id SCROLL_ID_MESH_LOD_GEO_LIST; }

window { class "button"; title "Set"; obs 0,1; offset 0,2; xpos 2; winsize 54,20; border; 
id SCROLL_ID_MESH_LOD_SETDIST; }
window { class "edit"; obs 1,0; offset 2,0; border; invborder; backcolor 4292861919; winsize 134,20;
id SCROLL_ID_MESH_LOD_DIST; }
