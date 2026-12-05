#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	pos 	0,896,1280,128;
	border;
}

window { class "button"; border; flip; pos 2,2,32,32; title "SO"; id DCSGUIID_SET_OBJECT; tips "Add Object";}
window { class "button"; border; flip; obs 1,0; title "RO"; id DCSGUIID_REMOVE_OBJECT;}

window { class "button"; border; flip; obs 2,0; id DCSGUIID_TERRAIN_GRID; title "W"; tips "Show Grid";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_TERRAIN_CLIFF_TRANSPARENCY; title "T"; tips "Cliffs Transparency";}
window { class "button"; border; flip; obs 1,0; id DCSGUIID_SCENE_SHADOWMAP; title "S"; tips "Shadow Map Update";}

window { class "vdwndstd"; border; obs 2,0; id DCSGUIID_CURRENT_MAP_OBJECT; tips "Selected Map Object"; }
window { class "button"; border; obs 1,0; id DCSGUIID_MAPOBJECT_ROTATE_CW; title "R+"; tips "Rotate Object CW";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPOBJECT_ROTATE_CCW; title "R-"; tips "Rotate Object CCW";}
window { class "button"; border; obs 1,0; id DCSGUIID_MAPOBJECT_DELETE; title "D"; tips "Delete Object";}
window { class "droplist"; border; invborder; obs 1,0; offset 2,0; winsize 100,20; id DCSGUIID_MAPOBJECT_PLAYSIDE_DROPLIST; title "Neutral"; tips "Object owner";}

window { class "shelf"; border; invborder; pos 2,40,1254,36; id DCSGUIID_OBJECT_PALLETE;}
window { class "shelf"; border; invborder; obs 0,1; offset 0,4; id DCSGUIID_MAP_OBJECTS;}
