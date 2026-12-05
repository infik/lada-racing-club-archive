#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	pos 	0,896,1280,128;
	border;
}

window { class "button"; border; flip; pos 2,2,32,32; title "SU"; id DCSGUIID_SET_UNIT;}
window { class "button"; border; flip; obs 1,0; title "RU"; id DCSGUIID_REMOVE_UNIT;}

window { class "button"; border; flip; obs 2,0; id DCSGUIID_TERRAIN_GRID; title "W";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_TERRAIN_CLIFF_TRANSPARENCY; title "T";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_SCENE_SHADOWMAP; title "S";}

window { class "vdwndstd"; border; obs 2,0; id DCSGUIID_CURRENT_MAP_UNIT; }
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_ROTATE_CW; title "R+";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_ROTATE_CCW; title "R-";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPUNIT_DELETE; title "D";}
window { class "droplist"; border; invborder; obs 1,0; offset 2,0; winsize 100,20; id DCSGUIID_MAPUNIT_PLAYSIDE_DROPLIST; title "Neutral";}
window { class "button"; border; obs 1,0; offset 4,0; winsize 32,32; id DCSGUIID_MAPUNIT_ADD_SUBUNIT; title "+";}
window { class "shelf"; border; invborder; flip; obs 1,0; offset 4,0; winsize 260,36; id DCSGUIID_MAPUNIT_TEAM;}
window { class "button"; border; obs 1,0; winsize 32,32; offset 4,0; id DCSGUIID_MAPUNIT_DEL_SUBUNIT; title "-";}


window { class "vdwndstd"; border; invborder; backcolor 0; pos 2,40,1254,36; id DCSGUIID_UNIT_PALLETE;}
window { class "vdwndstd"; border; invborder; backcolor 0; obs 0,1; offset 0,4; id DCSGUIID_MAP_UNITS;}
