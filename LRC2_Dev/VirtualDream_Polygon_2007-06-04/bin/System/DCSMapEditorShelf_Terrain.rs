#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	pos 	0,896,1280,128;
	border;
}

window { class "button"; border; flip; pos 1,1,32,32; title "SU"; id DCSGUIID_TERRAIN_SURF_UP_EDIT_MODE; tips "Shift Up";}
window { class "button"; border; flip; obs 1,0; title "SD"; id DCSGUIID_TERRAIN_SURF_DOWN_EDIT_MODE; tips "Shift Down";}
window { class "button"; border; flip; obs 1,0; title "SR"; id DCSGUIID_TERRAIN_SURF_RELAX_EDIT_MODE; tips "Relax";}
window { class "button"; border; flip; obs 1,0; title "SZ"; id DCSGUIID_TERRAIN_SURF_SET_EDIT_MODE; tips "Set";}
window { class "button"; border; flip; obs 1,0; title "CO"; id DCSGUIID_TERRAIN_SHOW_COLLISION_OBJECT; tips "Show Collision Object";}


window { class "button"; border; flip; obs 2,0; id DCSGUIID_TERRAIN_ACTIVE_BRUSH; title "B"; }
window { class "button"; border; flip; obs 1,0; id DCSGUIID_TERRAIN_ACTIVE_CLIFF; title "C"; }

window { class "button"; border; flip; obs 2,0; id DCSGUIID_TERRAIN_GRID; title "W";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_TERRAIN_CLIFF_TRANSPARENCY; title "T";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_SCENE_SHADOWMAP; title "S";}

window { class "vdwndstd"; border; invborder; backcolor 0; pos 2,34,1270,36; id DCSGUIID_TERRAIN_SURF_BRUSHES_BACKGROUND;}
window { class "vdwndstd"; border; invborder; backcolor 0; obs 0,1; offset 0,4; id DCSGUIID_TERRAIN_SURF_CLIFFS_BACKGROUND;}
