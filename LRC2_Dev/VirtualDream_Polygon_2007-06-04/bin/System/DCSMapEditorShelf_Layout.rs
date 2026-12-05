#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	pos 	0,896,1280,128;
	border;
}

window { class "button"; border; flip; pos 1,1,32,32; title "S"; id DCSGUIID_SHOW_WALKMAP;}
window { class "button"; border; flip; obs 1,0; title "H"; id DCSGUIID_ARENAEDITOR_HIDEBLOCKED;}
window { class "button"; border; flip; obs 1,0; title "E"; id DCSGUIID_EDIT_WALKMAP;}

window { class "button"; border; flip; obs 1,0; title "SB"; id DCSGUIID_ARENAEDITOR_SETBLOCK_MODE;}
window { class "button"; border; flip; obs 1,0; title "CB"; id DCSGUIID_ARENAEDITOR_CLRBLOCK_MODE;}



window { class "button"; border; obs 2,0; title "L"; id DCSGUIID_ARENAEDITOR_LOAD_INFO_FROM_TERRAIN;}


window { class "button"; border; flip; obs 2,0; id DCSGUIID_TERRAIN_GRID; title "W";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_TERRAIN_CLIFF_TRANSPARENCY; title "T";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_SCENE_SHADOWMAP; title "S";}

window { class "button"; border; flip; obs 2,0; id DCSGUIID_LAYOUT_SHOW_STACKS; title "SS";}
window { class "button"; border; obs 1,0; id DCSGUIID_LAYOUT_PLACE_STACK0; title "S0";}
window { class "button"; border; obs 1,0; id DCSGUIID_LAYOUT_STACK0_UNITS_ORIENTATION; title "A0";}
window { class "button"; border; obs 1,0; id DCSGUIID_LAYOUT_PLACE_STACK1; title "S1";}
window { class "button"; border; obs 1,0; id DCSGUIID_LAYOUT_STACK1_UNITS_ORIENTATION; title "A1";}


/*
window { class "vdwndstd"; border; obs 2,0; id DCSGUIID_CURRENT_MAP_UNIT; }
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_ROTATE_CW; title "R+";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_ROTATE_CCW; title "R+";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_DELETE; title "D";}

window { class "vdwndstd"; border; invborder; backcolor 0; pos 2,34,1270,36; id DCSGUIID_UNIT_PALLETE;}
window { class "vdwndstd"; border; invborder; backcolor 0; obs 0,1; offset 0,4; id DCSGUIID_MAP_UNITS;}
*/