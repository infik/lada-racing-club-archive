#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Brush Parameters";
	pos 	0,0,200,532;
	border;
}
window
{
	class	"button";
	title	"Brush Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}
window { class	"text";	title "Parent"; obs 0,1; offset 0,2; xpos 2; winsize 50,20; }
window { class	"droplist"; obs 1,0; offset 0,2; border; winsize 142,20; id SCROLL_ID_TERRAIN_PARENTBRUSH;}

window { class	"text";	title "Textures"; obs 0,1; offset 0,2; xpos 2; winsize 110,20; }
window { class "list"; obs 0,1; offset 0,2; winsize 192,60; border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_BRUSHTEXTURESLIST; }

window { class	"button"; title "Add"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; id SCROLL_ID_TERRAIN_ADDBRUSHTEXTURE; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_DELBRUSHTEXTURE; }

window { class "text"; title "Tile U"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_TILE_U;}

window { class "text"; title "Tile V"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_TILE_V;}

window { class "text"; title "Offset U"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_OFFSET_U;}

window { class "text"; title "Offset V"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_OFFSET_V;}

window { class "text"; title "Rotate"; obs 0,1; offset 0,4; xpos 2; winsize 60,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_ANGLE;}

window { class	"button"; title "Displacement Texture"; obs 0,1; offset 0,4; xpos 2; winsize 162,20; border; id SCROLL_ID_TERRAIN_SETDISPLACEMENT; }
window { class	"button"; title "Clr"; obs 1,0; offset 2,0; winsize 29,20; border; id SCROLL_ID_TERRAIN_CLRDISPLACEMENT; }
window { class	"text";	title "No"; obs 0,1; offset 0,2; xpos 2; winsize 192,20;border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_DISPLACEMENTTEXTURE;}
window { class	"text";	title "Power"; obs 0,1; offset 0,2; xpos 2; winsize 50,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_DISPPOWER;}
window { class	"text";	title "Offset"; obs 0,1; offset 0,2; xpos 2; winsize 50,20;}
window { class "edit"; obs 1,0; offset 4,0; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_DISPOFFSET;}


window { class	"button"; title "Normal Map"; obs 0,1; offset 0,4; xpos 2; winsize 162,20; border; id SCROLL_ID_TERRAIN_SETNORMALMAP; }
window { class	"button"; title "Clr"; obs 1,0; offset 2,0; winsize 29,20; border; id SCROLL_ID_TERRAIN_CLRNORMALMAP; }
window { class	"text";	obs 0,1; offset 0,2; xpos 2; winsize 192,20;border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_NORMALMAPTEXTURE;}
//window { class "edit"; obs 0,1; offset 0,2; winsize 100,20; border; invborder; id SCROLL_ID_TERRAIN_INNERBRUSH;}

window { class "checkbox"; title "Block Walkmap Nodes"; obs 0,1; offset 0,2; winsize 180,20; id SCROLL_ID_TERRAIN_BRUSH_BLOCKWALKMAP;}
window { class "button"; title "Fill All Terrain"; border; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_TERRAIN_BRUSH_FILLTERRAIN;}
window { class "checkbox"; title "Water Brush"; obs 0,1; offset 0,2; winsize 180,20; id SCROLL_ID_TERRAIN_WATER_BRUSH;}
window { class "checkbox"; title "Apply Height"; obs 0,1; offset 0,2; winsize 100,20; id SCROLL_ID_TERRAIN_BRUSH_FIXED_HEIGHT;}
window { class "edit"; obs 1,0; offset 2,0; winsize 90,20; border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_BRUSH_FIXED_HEIGHT_VALUE;}
window { class	"button"; title "Apply Height To Brush"; obs 0,1; offset 0,4; xpos 2; winsize 192,20; border; id SCROLL_ID_TERRAIN_APPLY_FIXED_HEIGHT_TO_BRUSH; }
