#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Cliffs";
	pos 	0,0,200,1232;
	border;
}
window
{
	class	"button";
	title	"Cliffs";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Not loaded"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SET_NAME; }
window { class	"button"; title "Load"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; id SCROLL_ID_TERRAIN_CLIFF_SET_LOAD; }
window { class	"button"; title "Save"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_CLIFF_SET_SAVE; }
window { class	"button"; title "Save As"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_CLIFF_SET_SAVEAS; }
window { class "list"; obs 0,1; offset 0,2; xpos 2; winsize 192,280; border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_CLIFF_SET_LIST; }

window { class	"button"; title "Add Brush"; obs 0,1; offset 0,2; xpos 2; winsize 96,20; border; id SCROLL_ID_TERRAIN_CLIFF_SET_ADD;}
window { class	"button"; title "Del Brush"; obs 1,0; offset 1,0; border; id SCROLL_ID_TERRAIN_CLIFF_SET_DEL;}

window { class	"text"; title "Cliff Parameters"; obs 0,1; offset 0,2; xpos 2; winsize 192,20;}
window { class	"edit"; border; invborder; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_NAME; }
window { class	"text"; title "Geometry File:"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"button"; title "file..."; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; id SCROLL_ID_TERRAIN_CLIFF_SET_GFILE;}

window { class	"text"; title "Technique:"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"button"; title "file..."; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; id SCROLL_ID_TERRAIN_CLIFF_SET_TECH;}

window { class	"text"; title "Paint Material:"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"button"; title "file..."; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; id SCROLL_ID_TERRAIN_CLIFF_SET_MATERIAL;}

window { class	"text"; title "Sound:"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"edit"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; invborder; id SCROLL_ID_TERRAIN_CLIFF_SOUND;}

window { class	"text"; title "Terrain Offset:"; obs 0,1; offset 0,2; winsize 192,20; }
window { class	"edit"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; invborder; id SCROLL_ID_TERRAIN_CLIFF_OFFSET;}

window { class	"checkbox"; title "Internal Cliff nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_INTERNAL_NODES;}
window { class	"checkbox"; title "Internal T nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_KEEP_INTERNAL_TERRAIN_NODES;}
window { class	"checkbox"; title "Border T nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_KEEP_BORDER_TERRAIN_NODES;}
window { class	"checkbox"; title "Allow T nodes paint"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_ALLOW_TNODES_PAINT;}
window { class	"checkbox"; title "Apply Offset Int Nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_APPLY_OFFSET_INT_NODES;}
window { class	"checkbox"; title "Apply Offset Ext Nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_APPLY_OFFSET_EXT_NODES;}
window { class	"checkbox"; title "Simple Tiling mode"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SIMPLE_TILING_MODE;}
window { class	"checkbox"; title "Apply Material Int Nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_APPLY_MATERIAL_INT_NODES;}
window { class	"checkbox"; title "Apply Material Ext Nodes"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_APPLY_MATERIAL_EXT_NODES;}
window { class	"checkbox"; title "Y Random scale"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_Y_RANDOM_SCALE;}
window { class	"checkbox"; title "Water"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_WATER;}
window { class	"checkbox"; title "Int Nodes Y Rnd Rotate"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_Y_RANDOM_ROTATE;}
window { class	"checkbox"; title "Int Nodes Y Rotate 90 snap"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_Y_ROTATE_SNAP;}
window { class	"checkbox"; title "Ext Nodes Y Rnd Rotate"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_Y_RANDOM_ROTATE_EXT;}
window { class	"checkbox"; title "Ext Nodes Y Rotate 90 snap"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_Y_ROTATE_SNAP_EXT;}
window { class	"checkbox"; title "Deform Geometry"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_DEFORM_GEOMETRY;}
window { class	"checkbox"; title "Wave Animation"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_WAVE_ANIMATION;}
window { class	"checkbox"; title "Shadowmap cast"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SHADOWMAP_CAST;}
window { class	"checkbox"; title "Shadowmap recieve"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SHADOWMAP_RECIEVE;}
window { class	"checkbox"; title "Ex Render"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_EX_RENDER;}
window { class	"checkbox"; title "Camview Transparent"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_CAMVIEW_TRANSPARENT;}
window { class	"checkbox"; title "Shadowmap Cast CW"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SHADOWMAP_CAST_CW;}


window { class	"button"; title "Edit Mode"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; flip; id SCROLL_ID_TERRAIN_CLIFF_EDITMODE; backcolor_on 4294901760;}
window { class	"checkbox"; title "Eraser mode"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_ERASER_MODE;}
window { class	"checkbox"; title "Single object"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_TERRAIN_CLIFF_SINGLE_OBJECT_MODE;}
